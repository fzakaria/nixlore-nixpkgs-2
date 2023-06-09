From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faust: replace qt4 with qt5
Date: Fri, 09 Jun 2023 09:43:43 +0000
Message-ID: <215561.c1584287257@nixpkgs.nixlore.dev>
In-Reply-To: <215561@nixpkgs.nixlore.dev>
References: <215561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215561#issuecomment-1584287257
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with the following procedure:
```bash
nix-shell -p nixpkgs-review --run "nixpkgs-review pr 215561"
echo "process = _,_; " >> tst.dsp
faust2jaqt tst.dsp && ./tst
```
This succeeds, with the only package reported to fail building being `zrythm`, which was updated just yesterday (#231486).
