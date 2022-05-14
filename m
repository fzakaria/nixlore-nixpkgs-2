From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcan.arcan: 0.6.1 -> 0.6.1.1
Date: Sat, 14 May 2022 20:38:00 +0000
Message-ID: <173056.rc873072382@nixpkgs.nixlore.dev>
In-Reply-To: <173056.patch.d7251c42aa66@nixpkgs.nixlore.dev>
References: <173056@nixpkgs.nixlore.dev> <173056.patch.d7251c42aa66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173056#discussion_r873072382
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/arcan/default.nix b/pkgs/desktops/arcan/arcan/default.nix
> @@ -48,13 +48,13 @@
> [...]
> +  version = "0.6.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "letoram";
>      repo = "arcan";
>      rev = version;
> -    hash = "sha256-2do4+6KB0AAcJk22mN0IA/e/bPaeGipLjI4RSTPqLBg=";
> +    sha256 = "1xxx4k7007ljn0r4f6bhhksharc7y8qgxfhdrjq76v46482mmlpr";

```suggestion
    hash = "sha256-+dJaBSKGbHOwzA26/jDyh2UF9YRwGUcysJIeAM4kvfc=";
```
