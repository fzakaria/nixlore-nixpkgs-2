From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Apprainbarf: init at 1.4
Date: Thu, 20 Aug 2020 23:47:25 +0000
Message-ID: <95872.rc474331157@nixpkgs.nixlore.dev>
In-Reply-To: <95872.patch.1683f3ae53d7@nixpkgs.nixlore.dev>
References: <95872@nixpkgs.nixlore.dev> <95872.patch.1683f3ae53d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95872#discussion_r474331157
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -16716,6 +16716,21 @@ let
>      };
>    };
>  
> +  Rainbarf = buildPerlModule {
> +    pname = "Rainbarf";

```suggestion
  Apprainbarf = buildPerlModule {
    pname = "Apprainbarf";
```
The attribute name and pname should follow the conventions. Also use `perlPackages.Apprainbarf` in the commit message and PR title.
