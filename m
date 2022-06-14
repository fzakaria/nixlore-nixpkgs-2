From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: use SRI hash format, reformat the package, minor buildInputs changes
Date: Tue, 14 Jun 2022 01:06:03 +0000
Message-ID: <177349.rc896285893@nixpkgs.nixlore.dev>
In-Reply-To: <177349.rc896153972@nixpkgs.nixlore.dev>
References: <177349@nixpkgs.nixlore.dev> <177349.rc896153972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177349#discussion_r896285893
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -10,27 +19,27 @@
> [...]
> -  pname = "coreutils${optionalString (!minimal) "-full"}";
> +  pname = "coreutils${lib.optionalString (!minimal) "-full"}";
>    version = "9.1";
>  
>    src = fetchurl {
>      url = "mirror://gnu/coreutils/coreutils-${version}.tar.xz";
> -    sha256 = "sha256:08q4b0w7mwfxbqjs712l6wrwl2ijs7k50kssgbryg9wbsw8g98b1";
> +    sha256 = "sha256-YaH0ENeLp+fzelpPUObRMgrKMzdUhKMlXt3xejhYBCM=";

For some strange reason, `hash =` returns an error saying `sha256 required`.
