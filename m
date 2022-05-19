From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Thu, 19 May 2022 20:13:17 +0000
Message-ID: <135966.rc877501439@nixpkgs.nixlore.dev>
In-Reply-To: <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r877501439
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30143,6 +30143,8 @@ with pkgs;
>  
>    wrapThunderbird = callPackage ../applications/networking/mailreaders/thunderbird/wrapper.nix { };
>  
> +  wp4nix = callPackage ../development/tools/wp4nix { };

wp4nix is already packaged and can be removed :)
