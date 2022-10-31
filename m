From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Mon, 31 Oct 2022 18:35:07 +0000
Message-ID: <133537.rc1009741054@nixpkgs.nixlore.dev>
In-Reply-To: <133537.rc996697348@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.rc996697348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r1009741054
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1064,6 +1064,8 @@ with pkgs;
>      { name = "validate-pkg-config"; deps = [ findutils pkg-config ]; }
>      ../build-support/setup-hooks/validate-pkg-config.sh;
>  
> +  patch-ppd-files = callPackage ../build-support/setup-hooks/patch-ppd-files {};

I agree.  Adding `Hook` in hooks' names seems helpful in general.  Done.
