From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackbox: 2.0.0 -> 1.20220610
Date: Thu, 31 Aug 2023 01:24:32 +0000
Message-ID: <252426.rc1310997172@nixpkgs.nixlore.dev>
In-Reply-To: <252426.rc1310772740@nixpkgs.nixlore.dev>
References: <252426@nixpkgs.nixlore.dev> <252426.rc1310772740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252426#discussion_r1310997172
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/blackbox/default.nix b/pkgs/applications/version-management/blackbox/default.nix
> @@ -13,13 +13,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "blackbox";
> -  version = "2.0.0";
> +  version = "1.20220610";

Is there a reason to choose `unstable-`? Their latest tag is [`v1.20220610`](https://github.com/StackExchange/blackbox/tags), which seems to be used by [other repositories](https://repology.org/project/blackbox-vcs/versions)
