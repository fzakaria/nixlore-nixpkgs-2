From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libportal: update patches
Date: Thu, 18 Aug 2022 08:53:09 +0000
Message-ID: <187057.rc948832442@nixpkgs.nixlore.dev>
In-Reply-To: <187057.patch.5f06e7ac034a@nixpkgs.nixlore.dev>
References: <187057@nixpkgs.nixlore.dev> <187057.patch.5f06e7ac034a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187057#discussion_r948832442
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libportal/default.nix b/pkgs/development/libraries/libportal/default.nix
> @@ -30,11 +30,12 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-wDDE43UC6FBgPYLS+WWExeheURCH/3fCKu5oJg7GM+A=";
>    };
>  
> +  # TODO: remove on next release

Can you please specify after which release version this patch will be included? Is there a link to a upstream issue or PR?
