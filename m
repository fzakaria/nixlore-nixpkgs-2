From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu-utils: remove qemu dependency
Date: Wed, 29 Jun 2022 06:17:00 +0000
Message-ID: <179138.rc909236395@nixpkgs.nixlore.dev>
In-Reply-To: <179138.patch.312d91f14d33@nixpkgs.nixlore.dev>
References: <179138@nixpkgs.nixlore.dev> <179138.patch.312d91f14d33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179138#discussion_r909236395
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/utils.nix b/pkgs/applications/virtualization/qemu/utils.nix
> @@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
>      cp "${qemu}/bin/qemu-img" "$out/bin/qemu-img"

Are these all statically linked? Or how can these be copied without needing a dependency on qemu libs (if any)?
