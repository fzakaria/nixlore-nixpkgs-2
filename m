From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-init: 0.1.1 -> 0.2.0
Date: Mon, 20 Mar 2023 13:42:13 +0000
Message-ID: <222105.rc1142141079@nixpkgs.nixlore.dev>
In-Reply-To: <222105.rc1142137912@nixpkgs.nixlore.dev>
References: <222105@nixpkgs.nixlore.dev> <222105.rc1142137912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222105#discussion_r1142141079
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nix-init/default.nix b/pkgs/tools/nix/nix-init/default.nix
> @@ -1,43 +1,79 @@
> [...]
>  , nix
>  , nurl
> -, callPackage
> -, spdx-license-list-data
>  }:
>  
> +let
> +  get-nix-license = callPackage ./get-nix-license.nix { };

switched to `import` and passed the explicit dependencies
