From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espanso: 0.7.3 -> 2.1.8
Date: Thu, 11 May 2023 06:39:21 +0000
Message-ID: <231062.c1543420025@nixpkgs.nixlore.dev>
In-Reply-To: <231062@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062#issuecomment-1543420025
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: hash mismatch in fixed-output derivation '/nix/store/v77jfpr4nvrh8ldp8llsvmimdbh7scn0-py-sr25519-bindings-unstable-2023-03-15-vendor.tar.gz.drv':
>          specified: sha256-MwJr6D1akKc+ImCTn4fj8fRuL+PdCmv39usMmcEvPa0=
>             got:    sha256-7fDlEYWOiRVpG3q0n3ZSS1dfNCOh0/4pX/PbcDBvoMI=
> ```

Looks like this was intended for #231103
