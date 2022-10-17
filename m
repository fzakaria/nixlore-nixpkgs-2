From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Mon, 17 Oct 2022 07:27:23 +0000
Message-ID: <133537.rc996697348@nixpkgs.nixlore.dev>
In-Reply-To: <133537.patch.075d11213142@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.patch.075d11213142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r996697348
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1064,6 +1064,8 @@ with pkgs;
>      { name = "validate-pkg-config"; deps = [ findutils pkg-config ]; }
>      ../build-support/setup-hooks/validate-pkg-config.sh;
>  
> +  patch-ppd-files = callPackage ../build-support/setup-hooks/patch-ppd-files {};

The naming convention of other hooks suggests this should be named: `patchPpdFilesHook`. What do you think?
