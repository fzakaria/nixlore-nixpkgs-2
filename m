From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update x2go client & server
Date: Thu, 10 Jun 2021 18:51:15 +0000
Message-ID: <126441.rc649440688@nixpkgs.nixlore.dev>
In-Reply-To: <126441.patch.c7937f0a3de2@nixpkgs.nixlore.dev>
References: <126441@nixpkgs.nixlore.dev> <126441.patch.c7937f0a3de2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126441#discussion_r649440688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/x2goserver/default.nix b/pkgs/applications/networking/remote/x2goserver/default.nix
> @@ -8,8 +8,8 @@ let
>    version = "4.1.0.3";
>  
>    src = fetchurl {
> -    url = "http://code.x2go.org/releases/source/x2goserver/${pname}-${version}.tar.gz";
> -    sha256 = "1l6wd708kbipib4ldprfiihqmj4895nifg0bkws4x97majislxk7";
> +    url = "http://code.x2go.org/releases/source/${pname}/${pname}-${version}.tar.gz";

```suggestion
    url = "https://code.x2go.org/releases/source/${pname}/${pname}-${version}.tar.gz";
```
