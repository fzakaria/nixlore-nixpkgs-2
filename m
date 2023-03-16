From: "developer-guy" <developer-guy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bom: init at 0.4.1
Date: Thu, 16 Mar 2023 07:15:48 +0000
Message-ID: <221344.c1471433219@nixpkgs.nixlore.dev>
In-Reply-To: <221344@nixpkgs.nixlore.dev>
References: <221344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221344#issuecomment-1471433219
X-GitHub-Login: developer-guy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried building with `nix run nixpkgs#nixpkgs-review pr 221344` and got this output:
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/3gj8syq852gx8xj7m0n5x47yr1053y2i-bom-0.4.1-go-modules.drv':
>          specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
>             got:    sha256-m5IK/+mbwGSX8tQUMED8+H52o89QOJk8mhUXumZm+wo=
> error: 1 dependencies of derivation '/nix/store/l29x2546y2bpwic0r9zyh2fmlvay0mzl-bom-0.4.1.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/2ngxvpws77cwmzrybzwv94q1b7p7c60s-review-shell.drv' failed to build
> ```

thank you I fixed it accordingly
