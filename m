From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11: Source startup files for various shells
Date: Thu, 25 Aug 2022 20:58:28 +0000
Message-ID: <187620.rc955418468@nixpkgs.nixlore.dev>
In-Reply-To: <187620.patch.f7a252eaf0ce@nixpkgs.nixlore.dev>
References: <187620@nixpkgs.nixlore.dev> <187620.patch.f7a252eaf0ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187620#discussion_r955418468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sddm.nix b/nixos/tests/sddm.nix
> @@ -65,5 +66,99 @@ let
> [...]
> +  key = shell name
> +  value = list of profile files
> +          these files will be created in user's home directory
> +          each will be prefixed with a "."
> +  */
> +  profileTestConfigs = {
> +    bash = [ "bash_profile" "bash_login" "profile" ];
> +    #zsh = [ "zprofile" ];

Why is this commented?
