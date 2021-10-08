From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avogadro2: 1.94.0 -> 1.95.1
Date: Fri, 08 Oct 2021 15:34:02 +0000
Message-ID: <140975.rc725113176@nixpkgs.nixlore.dev>
In-Reply-To: <140975.patch.aa02e7f8280f@nixpkgs.nixlore.dev>
References: <140975@nixpkgs.nixlore.dev> <140975.patch.aa02e7f8280f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140975#discussion_r725113176
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/avogadro2/default.nix b/pkgs/applications/science/chemistry/avogadro2/default.nix
> @@ -2,7 +2,15 @@
> [...]
>  }:
>  
> -stdenv.mkDerivation rec {
> +let
> +  avogadroI18N = fetchFromGitHub {
> +    owner = "OpenChemistry";
> +    repo = "avogadro-i18n";
> +    rev = "3b8a86cc37e988b043d1503d2f11068389b0aca3";

How is that version tied to the Avogadro version?
