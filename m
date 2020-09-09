From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thermald: 2.2 -> 2.3
Date: Wed, 09 Sep 2020 05:36:51 +0000
Message-ID: <97469.c689316282@nixpkgs.nixlore.dev>
In-Reply-To: <97469@nixpkgs.nixlore.dev>
References: <97469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97469#issuecomment-689316282
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran:
```
$ nix-shell -p nixpkgs-fmt --run "nixpkgs-fmt pkgs/tools/system/thermald/default.nix"
these paths will be fetched (0.90 MiB download, 3.64 MiB unpacked):
  /nix/store/2yv66xci59v5pjl56zmhv5i1rrv1fizb-nixpkgs-fmt-1.0.0
  /nix/store/bgdqr36i8csfda3yfq5asbcnsdkwrklc-bash-interactive-4.4-p23-dev
copying path '/nix/store/bgdqr36i8csfda3yfq5asbcnsdkwrklc-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2yv66xci59v5pjl56zmhv5i1rrv1fizb-nixpkgs-fmt-1.0.0' from 'https://cache.nixos.org'...
0 / 1 have been reformatted
```
I don't know why no reformatting was applied. Fixed up the sorting and all other issues manually.
