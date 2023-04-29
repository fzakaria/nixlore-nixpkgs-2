From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discord-development: init at {0.0.216,0.0.8778}
Date: Sat, 29 Apr 2023 23:49:39 +0000
Message-ID: <226632.rc1181142048@nixpkgs.nixlore.dev>
In-Reply-To: <226632.rc1172968199@nixpkgs.nixlore.dev>
References: <226632@nixpkgs.nixlore.dev> <226632.rc1172968199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226632#discussion_r1181142048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39592,6 +39592,12 @@ with pkgs;
>      branch = "canary";
>    };
>  
> +  discord-development = import ../applications/networking/instant-messengers/discord {
> +    inherit lib stdenv;
> +    inherit (pkgs) callPackage fetchurl;
> +    branch = "development";
> +  };

Then this needs a comment otherwise the next person is asking themselves possible the same thing as I did
