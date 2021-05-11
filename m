From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottom-rs: init at unstable-2021-04-27
Date: Tue, 11 May 2021 01:35:47 +0000
Message-ID: <120937.c837612353@nixpkgs.nixlore.dev>
In-Reply-To: <120937@nixpkgs.nixlore.dev>
References: <120937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120937#issuecomment-837612353
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Please see https://github.com/NixOS/nixpkgs/pull/120937#issuecomment-827963063 and the discussion following it.

Your commit does not build on my machine:
```
error: hash mismatch in fixed-output derivation '/nix/store/9ri84i1bg9wzvsijjmpqw66wqzyav182-bottom-rs-unstable-2021-04-27-vendor.tar.gz.drv':
         specified: sha256-PtDKaXPuD+KHygy/wBAoQac1K7S05MH2Tm4l865531s=
            got:    sha256-PLVXL2kfQt8N3Pld+ogt1k0p0pVKUKFcAi9TkRhF9c0=
error: 1 dependencies of derivation '/nix/store/f5z7qz523k69nj9ackq40ri0w47ryf7g-bottom-rs-unstable-2021-04-27.drv' failed to build
```

Do you have any clue why this would be happening?
