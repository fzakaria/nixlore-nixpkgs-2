From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owmods-cli: init at 0.10.0
Date: Tue, 18 Apr 2023 20:24:55 +0000
Message-ID: <226771.rc1170532195@nixpkgs.nixlore.dev>
In-Reply-To: <226771.rc1170114896@nixpkgs.nixlore.dev>
References: <226771@nixpkgs.nixlore.dev> <226771.rc1170114896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226771#discussion_r1170532195
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38870,6 +38870,8 @@ with pkgs;
>      jre = jre8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
>    });
>  
> +  owmods-cli = callPackage ../application/misc/owmods-cli { };

Fixed the mistake with `application` and cleaned the commit message.
