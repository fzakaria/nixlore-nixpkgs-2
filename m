From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spirv-headers: 1.5.3 -> 2020-01-27
Date: Fri, 26 Feb 2021 17:01:18 +0000
Message-ID: <114366.rc583783083@nixpkgs.nixlore.dev>
In-Reply-To: <114366.rc583722772@nixpkgs.nixlore.dev>
References: <114366@nixpkgs.nixlore.dev> <114366.rc583722772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114366#discussion_r583783083
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spirv-headers/default.nix b/pkgs/development/libraries/spirv-headers/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.5.4.raytracing.fixed";
>  
>    src = fetchFromGitHub {
>      owner = "KhronosGroup";
>      repo = "SPIRV-Headers";
>      rev = version;
> -    sha256 = "069sivqajp7z4p44lmrz23lvf237xpkjxd4lzrg27836pwqcz9bj";
> +    hash = "sha256:WKDiLHSe5v2Ieh9Q1nad4lgvTHY6Ji5PkdJkxXAV94k=";

Is there some general convention around this? I have seen both variants used
