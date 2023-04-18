From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owmods-cli: init at 0.10.0
Date: Tue, 18 Apr 2023 14:20:18 +0000
Message-ID: <226771.rc1170114896@nixpkgs.nixlore.dev>
In-Reply-To: <226771.patch.06e023e4cf8e@nixpkgs.nixlore.dev>
References: <226771@nixpkgs.nixlore.dev> <226771.patch.06e023e4cf8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226771#discussion_r1170114896
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38870,6 +38870,8 @@ with pkgs;
>      jre = jre8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
>    });
>  
> +  owmods-cli = callPackage ../application/misc/owmods-cli { };

```suggestion
  owmods-cli = callPackage ../applications/misc/owmods-cli { };
```
