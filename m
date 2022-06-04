From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coq.src can't be built on darwin (UTF-8 file names?)
Date: Sat, 04 Jun 2022 14:16:39 +0000
Message-ID: <176225.c1146621159@nixpkgs.nixlore.dev>
In-Reply-To: <176225@nixpkgs.nixlore.dev>
References: <176225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176225#issuecomment-1146621159
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed failure on `musl` as well:
```
$ nix build -f. pkgsMusl.coq.src --rebuild
error: hash mismatch in fixed-output derivation '/nix/store/mba2xjm41dm2bifpnvbn4cx0qqgknpim-source.drv':
         specified: sha256-h81nFqkuvZkMR7YLHy7laTq5yOhjMW+w6rYzncxvyD4=
            got:    sha256-DTspmwyD3Evl1CUmvUy2MonbLGUezvsHN3prmP9eK2I=
```
