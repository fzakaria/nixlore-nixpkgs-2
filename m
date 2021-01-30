From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dia: fix CVE-2019-19451
Date: Sat, 30 Jan 2021 17:55:12 +0000
Message-ID: <111327.rc567282141@nixpkgs.nixlore.dev>
In-Reply-To: <111327.patch.cd463399ff94@nixpkgs.nixlore.dev>
References: <111327@nixpkgs.nixlore.dev> <111327.patch.cd463399ff94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111327#discussion_r567282141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/dia/default.nix b/pkgs/applications/graphics/dia/default.nix
> @@ -13,6 +13,10 @@ stdenv.mkDerivation {
>      sha256 = "1fyxfrzdcs6blxhkw3bcgkksaf3byrsj4cbyrqgb4869k3ynap96";
>    };
>  
> +  patches = [
> +    ./CVE-2019-19451.patch

Can we fetch the patch from gnome instead of vendoring it?
