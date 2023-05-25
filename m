From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] papirus-nord: init at 3.2.0
Date: Thu, 25 May 2023 19:33:28 +0000
Message-ID: <232965.rc1205931531@nixpkgs.nixlore.dev>
In-Reply-To: <232965.patch.577c15ace894@nixpkgs.nixlore.dev>
References: <232965@nixpkgs.nixlore.dev> <232965.patch.577c15ace894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232965#discussion_r1205931531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/papirus-nord/default.nix b/pkgs/data/icons/papirus-nord/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  version = "3.2.0";
> +in
> +lib.checkListOfEnum "${pname}: accent colors" validAccents [ accent ]
> +
> +stdenvNoCC.mkDerivation
> +{
> +  inherit pname;
> +  inherit version;

```suggestion
stdenvNoCC.mkDerivation {
  inherit pname version;
```
