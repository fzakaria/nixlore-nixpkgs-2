From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx: remove deprecation message ambiguity
Date: Fri, 31 Mar 2023 08:37:22 +0000
Message-ID: <224037.rc1154193478@nixpkgs.nixlore.dev>
In-Reply-To: <224037.patch.65521f7212ee@nixpkgs.nixlore.dev>
References: <224037@nixpkgs.nixlore.dev> <224037.patch.65521f7212ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224037#discussion_r1154193478
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -511,9 +511,9 @@ mapAliases ({
> [...]
>    fwupdate = throw "fwupdate was merged into fwupd"; # Added 2020-05-19
>  
> -  fcitx = throw "fcitx4 is deprecated, please use fcitx5 instead."; # Added 2023-03-13
> -  fcitx-engines = throw "fcitx4 is deprecated, please use fcitx5 instead."; # Added 2023-03-13
> -  fcitx-configtools = throw "fcitx4 is deprecated, please use fcitx5 instead."; # Added 2023-03-13
> +  fcitx = throw "fcitx is deprecated, please use fcitx5 instead."; # Added 2023-03-13
> +  fcitx-engines = throw "fcitx-engines is deprecated, please use fcitx5 instead."; # Added 2023-03-13
> +  fcitx-configtools = throw "fcitx-configtools is deprecated, please use fcitx5 instead."; # Added 2023-03-13

```suggestion
  fcitx-configtool = throw "fcitx-configtool is deprecated, please use fcitx5 instead."; # Added 2023-03-13
```

A typo that nobody noticed...
