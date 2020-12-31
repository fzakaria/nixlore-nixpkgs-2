From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovito: 3.3.1 -> 3.3.5
Date: Thu, 31 Dec 2020 13:37:34 +0000
Message-ID: <108038.rc550484930@nixpkgs.nixlore.dev>
In-Reply-To: <108038.patch.159bb124ec48@nixpkgs.nixlore.dev>
References: <108038@nixpkgs.nixlore.dev> <108038.patch.159bb124ec48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108038#discussion_r550484930
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ovito/default.nix b/pkgs/development/python-modules/ovito/default.nix
> @@ -15,26 +15,25 @@
> [...]
>  
> -  enableParallelBuilding = true;
> -
>    meta = with stdenv.lib; {
>      description = "Scientific visualization and analysis software for atomistic simulation data";
>      homepage = "https://www.ovito.org";
> -    license = licenses.gpl3;
> +    license = licenses.gpl3Only; # dual-licensed under GPL3Only and MIT

```suggestion
    license = with licenses; [ gpl3Only mit ];
```
