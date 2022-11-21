From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {montserrat,b612}: fix build
Date: Mon, 21 Nov 2022 01:51:48 +0000
Message-ID: <200953.rc1027442119@nixpkgs.nixlore.dev>
In-Reply-To: <200953.patch.ca87d0cac8e6@nixpkgs.nixlore.dev>
References: <200953@nixpkgs.nixlore.dev> <200953.patch.ca87d0cac8e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200953#discussion_r1027442119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/b612/default.nix b/pkgs/data/fonts/b612/default.nix
> @@ -1,19 +1,24 @@
> [...]
> +    shopt -u extglob dotglob
>    '';
> -  sha256 = "0r3lana1q9w3siv8czb3p9rrb5d9svp628yfbvvmnj7qvjrmfsiq";
> +
> +  hash = "sha256-aJ3XzWQauPsWwEDAHT2rD9a8RvLv1kqU3krFXprmypk=";
>  
>    meta = with lib; {
>      homepage = "http://b612-font.com/";

```suggestion
    homepage = "https://b612-font.com/";
```
