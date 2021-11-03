From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsixel: 1.10.1 -> 1.10.3
Date: Wed, 03 Nov 2021 00:31:22 +0000
Message-ID: <142617.rc741550300@nixpkgs.nixlore.dev>
In-Reply-To: <142617.rc737333555@nixpkgs.nixlore.dev>
References: <142617@nixpkgs.nixlore.dev> <142617.rc737333555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142617#discussion_r741550300
X-GitHub-Login: ivan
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

:( sorry about that, I cherry-picked from an earlier attempt; fixed again. thanks.
