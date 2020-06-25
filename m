From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] use latest protobuf (3.12), remove overrides where possible
Date: Thu, 25 Jun 2020 08:44:34 +0000
Message-ID: <91446.rc445402444@nixpkgs.nixlore.dev>
In-Reply-To: <91446.rc445393998@nixpkgs.nixlore.dev>
References: <91446@nixpkgs.nixlore.dev> <91446.rc445393998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91446#discussion_r445402444
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1790,7 +1790,7 @@ in
>  
>    eschalot = callPackage ../tools/security/eschalot { };
>  
> -  esphome = callPackage ../tools/misc/esphome { };
> +  esphome = python3Packages.callPackage ../tools/misc/esphome { };

There is no need to override the `python` argument after my change.
