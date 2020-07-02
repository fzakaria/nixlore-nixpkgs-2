From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: build programs and tests against the shared library
Date: Thu, 02 Jul 2020 09:21:54 +0000
Message-ID: <91984.rc448868046@nixpkgs.nixlore.dev>
In-Reply-To: <91984.patch.f6ef3ac29433@nixpkgs.nixlore.dev>
References: <91984@nixpkgs.nixlore.dev> <91984.patch.f6ef3ac29433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91984#discussion_r448868046
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
> @@ -2,7 +2,8 @@
>  , fixDarwinDylibNames
>  , file
>  , legacySupport ? false
> -, enableShared ? true }:
> +, static ? false

I guess compatibility isn't a big deal here, but `pkgs/top-level/static.nix` reference should get fixed.
