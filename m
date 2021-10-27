From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsixel: 1.10.1 -> 1.10.3
Date: Wed, 27 Oct 2021 10:35:53 +0000
Message-ID: <142617.rc737333555@nixpkgs.nixlore.dev>
In-Reply-To: <142617.patch.3cd603dc6d17@nixpkgs.nixlore.dev>
References: <142617@nixpkgs.nixlore.dev> <142617.patch.3cd603dc6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142617#discussion_r737333555
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsixel/default.nix b/pkgs/development/libraries/libsixel/default.nix
> @@ -12,22 +12,15 @@
> [...]
>      repo = "libsixel";
>      rev = "v${version}";
> -    sha256 = "sha256-ACypJTFjXSzBjo4hQzUiJOqnaRaZnYX+/NublN9sbBo=";
> +    sha256 = "1nny4295ipy4ajcxmmh04c796hcds0y7z7rv3qd17mj70y8j0r2d";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs (line 11).
