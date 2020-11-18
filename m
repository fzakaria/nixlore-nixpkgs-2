From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdr-plus: init at 2020-10-29
Date: Wed, 18 Nov 2020 00:38:00 +0000
Message-ID: <102922.rc525618474@nixpkgs.nixlore.dev>
In-Reply-To: <102922.r532926358@nixpkgs.nixlore.dev>
References: <102922@nixpkgs.nixlore.dev> <102922.r532926358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102922#discussion_r525618474
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hdr-plus/0001-Update-to-Halide-10.0.0.patch b/pkgs/applications/graphics/hdr-plus/0001-Update-to-Halide-10.0.0.patch
> @@ -0,0 +1,183 @@
> [...]
> + bin/stack_frames.cpp       |  3 +--
> + src/halide_load_raw.h      |  1 -
> + 5 files changed, 31 insertions(+), 24 deletions(-)
> +
> +diff --git a/.github/workflows/main.yml b/.github/workflows/main.yml
> +index 7e16b27..0db6c41 100644
> +--- a/.github/workflows/main.yml
> ++++ b/.github/workflows/main.yml

I don't think this GitHub Actions stuff matters to nix.
