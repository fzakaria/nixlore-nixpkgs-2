From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 06 Mar 2023 18:44:10 +0000
Message-ID: <193679.rc1126877904@nixpkgs.nixlore.dev>
In-Reply-To: <193679.patch.5a61ea31716a@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.patch.5a61ea31716a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1126877904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10333,6 +10333,9 @@ with pkgs;
>  
>    smart-wallpaper = callPackage ../tools/X11/smart-wallpaper { };
>  
> +  nwaku = callPackage ../tools/security/nwaku { };
> +  nim-waku = nwaku;

```suggestion
  nwaku = callPackage ../tools/security/nwaku { };
```
Why do we need this alias?
