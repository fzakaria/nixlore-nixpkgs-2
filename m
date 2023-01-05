From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init labplot, cantor and supporting libraries
Date: Thu, 05 Jan 2023 22:05:39 +0000
Message-ID: <179752.rc1062936095@nixpkgs.nixlore.dev>
In-Reply-To: <179752@nixpkgs.nixlore.dev>
References: <179752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179752#discussion_r1062936095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -685,6 +686,7 @@ mapAliases ({
>  
>    ### L ###
>  
> +  labplot = libsForQt5.labplot; # Added 2022-06-30

```suggestion
```
we do not add aliases for new packages
