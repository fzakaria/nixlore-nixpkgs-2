From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: build with rust support
Date: Mon, 26 Jun 2023 08:35:22 +0000
Message-ID: <234311.rc1241826586@nixpkgs.nixlore.dev>
In-Reply-To: <234311.rc1241808421@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev> <234311.rc1241808421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311#discussion_r1241826586
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -9,6 +9,10 @@
>  , pahole
>  , lib
>  , stdenv
> +, rustc
> +, rustPlatform
> +, rust-bindgen
> +, rustfmt

apparently we don't
