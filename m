From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_meson:_0.57.1_=E2=86=92_0.58.0?=
Date: Mon, 04 Oct 2021 23:06:55 +0000
Message-ID: <124806.rc721775703@nixpkgs.nixlore.dev>
In-Reply-To: <124806.patch.277d025f7c6c@nixpkgs.nixlore.dev>
References: <124806@nixpkgs.nixlore.dev> <124806.patch.277d025f7c6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124806#discussion_r721775703
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -157,6 +157,13 @@ stdenv.mkDerivation {
>        url = "https://github.com/systemd/systemd/commit/ab1aa6368a883bce88e3162fee2bea14aacedf23.patch";
>        sha256 = "1b280l5jrjsg8qhsang199mpqjhkpix4c8bm3blknjnq9iv43add";
>      })
> +
> +    # Fix build with meson ≥ 0.57.2.

The was merged into upstream. https://github.com/systemd/systemd/pull/19297
