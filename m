From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] russ: init at unstable-2022-11-19
Date: Tue, 13 Dec 2022 07:00:02 +0000
Message-ID: <205478.c1347830192@nixpkgs.nixlore.dev>
In-Reply-To: <205478@nixpkgs.nixlore.dev>
References: <205478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205478#issuecomment-1347830192
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's currently failng with this:
```
checking for references to /build/ in /nix/store/1m9kh47pm255yya1dzzn7qgf5lj5iy16-russ-unstable-2022-11-19-vendor.tar.gz...
error: hash mismatch in fixed-output derivation '/nix/store/309cxwbn843g1x8xssaj48l9c1xmfs9b-russ-unstable-2022-11-19-vendor.tar.gz.drv':
         specified: sha256-9xNAcRxPNhOkcU/ePLcedToGLW6OI9eCJmHfy5Q6vFo=
            got:    sha256-H/lOUGAfSwh4ce06BbJf8tQcTg747hb5/cUzerBaflg=
error: 1 dependencies of derivation '/nix/store/03g8n38wa6vsbs8yswpw8d0kvz4xscwq-russ-unstable-2022-11-19.drv' failed to build
```
