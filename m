From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 6.10.1 -> 6.11.0, signal-desktop-beta: 6.11.0-beta.2 -> 6.12.0-beta.1
Date: Fri, 07 Apr 2023 11:16:19 +0000
Message-ID: <222980.rc1160634592@nixpkgs.nixlore.dev>
In-Reply-To: <222980.patch.f14564a4d47a@nixpkgs.nixlore.dev>
References: <222980@nixpkgs.nixlore.dev> <222980.patch.f14564a4d47a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222980#discussion_r1160634592
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -1,12 +1,12 @@
>  { callPackage }: builtins.mapAttrs (pname: attrs: callPackage ./generic.nix (attrs // { inherit pname; })) {
>    signal-desktop = {
>      dir = "Signal";
> -    version = "6.10.1";
> -    hash = "sha256-uWwRgP9iYirZU9x3QtS5lRGI7vLOOtX4B4fgVuYxkho=";
> +    version = "6.12.0";
> +    hash = "sha256-nhUrxwcE53QG2akSHCFKJR62ydwZ7d4LI+l4o1bgKJo=";

```suggestion
    version = "6.13.0";
    hash = "sha256-YnWPrbC5p/Y4gTfKjcBNP86wrD031RtEJb3gQt1GqU8="";
```
