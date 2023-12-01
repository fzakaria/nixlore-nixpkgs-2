From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googlefonts.*: init at unstable-2023-07-22
Date: Fri, 01 Dec 2023 11:07:12 +0000
Message-ID: <245363.rc1411946300@nixpkgs.nixlore.dev>
In-Reply-To: <245363.r1759560860@nixpkgs.nixlore.dev>
References: <245363@nixpkgs.nixlore.dev> <245363.r1759560860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245363#discussion_r1411946300
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8465,6 +8465,8 @@ with pkgs;
>  
>    google-fonts = callPackage ../data/fonts/google-fonts { };
>  
> +  googlefonts = callPackage ../data/fonts/googlefonts { };

```suggestion
  googlefonts = recurseIntoAttrs (callPackage ../data/fonts/googlefonts { });
```
