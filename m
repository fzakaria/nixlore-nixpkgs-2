From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.16-12235-a4f4b81e6 -> 0.0.19-12975-37383f421
Date: Thu, 21 Oct 2021 22:06:13 +0000
Message-ID: <141296.rc734077652@nixpkgs.nixlore.dev>
In-Reply-To: <141296.rc733989839@nixpkgs.nixlore.dev>
References: <141296@nixpkgs.nixlore.dev> <141296.rc733989839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141296#discussion_r734077652
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/rpcs3/default.nix b/pkgs/misc/emulators/rpcs3/default.nix
> @@ -1,26 +1,26 @@
> [...]
>    version = "${majorVersion}-${gitVersion}";
>  
>    src = fetchFromGitHub {
>      owner = "RPCS3";
>      repo = "rpcs3";
> -    rev = "a4f4b81e6b0c00f4c30f9f5f182e5fe56f9fb03c";
> +    rev = "479150b214c9a5b8bd5cefb997b58cd7ef3eaf27";
>      fetchSubmodules = true;

Yeah, unfortunately there's still the custom LLVM fork (which is 90% of the build time).
