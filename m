From: "zanculmarktum" <zanculmarktum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge Dev
Date: Thu, 12 Nov 2020 06:18:41 +0000
Message-ID: <101223.c725864554@nixpkgs.nixlore.dev>
In-Reply-To: <101223@nixpkgs.nixlore.dev>
References: <101223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101223#issuecomment-725864554
X-GitHub-Login: zanculmarktum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it runs when you append `LD_LIBRARY_PATH`, i.e.

```
$ LD_LIBRARY_PATH=/run/current-system/sw/lib microsoft-edge-dev
```

Not sure why this is the case.
