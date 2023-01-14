From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hred: init at 1.5.0
Date: Sat, 14 Jan 2023 18:52:14 +0000
Message-ID: <210332.c1382887666@nixpkgs.nixlore.dev>
In-Reply-To: <210332@nixpkgs.nixlore.dev>
References: <210332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210332#issuecomment-1382887666
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, one thing: can you add an update script? This should suffice:

```nix
passthru.updateScript = nix-update-script { };
```
