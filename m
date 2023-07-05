From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] bloodhound-python: init at 1.0.1
Date: Wed, 05 Jul 2023 20:09:24 +0000
Message-ID: <241748.rc1253596203@nixpkgs.nixlore.dev>
In-Reply-To: <241748@nixpkgs.nixlore.dev>
References: <241748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241748#discussion_r1253596203
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -348,6 +348,8 @@ with pkgs;
>  
>    blst = callPackage ../development/libraries/blst { };
>  
> +  bloodhound-python = callPackage ../tools/security/bloodhound-python { };

See comment above.
