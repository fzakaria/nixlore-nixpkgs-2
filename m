From: "mcamp-ata" <mcamp-ata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyter qtconsole no longer starts
Date: Thu, 02 Nov 2023 17:50:17 +0000
Message-ID: <176726.c1791257467@nixpkgs.nixlore.dev>
In-Reply-To: <176726@nixpkgs.nixlore.dev>
References: <176726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176726#issuecomment-1791257467
X-GitHub-Login: mcamp-ata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this problem the work around solution is to do something like

```
nix-shell -p qt5.full --run 'jupyter-qtconsole'
```

which will require allowing unsafe packages.
