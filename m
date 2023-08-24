From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde/gear: 23.04.3 -> 23.08.0
Date: Thu, 24 Aug 2023 15:35:59 +0000
Message-ID: <251163.rc1304516332@nixpkgs.nixlore.dev>
In-Reply-To: <251163.rc1304503574@nixpkgs.nixlore.dev>
References: <251163@nixpkgs.nixlore.dev> <251163.rc1304503574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251163#discussion_r1304516332
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/merkuro.nix b/pkgs/applications/kde/merkuro.nix
> @@ -89,14 +89,11 @@ mkDerivation rec {
> [...]
> -      --prefix PATH : "${lib.makeBinPath [ akonadi kdepim-runtime akonadi-search ]}"
> -  '';
> +  qtWrapperArgs = [''--prefix PATH : "${lib.makeBinPath [ akonadi kdepim-runtime akonadi-search ]}"''];
>  
>    meta = with lib; {
>      description = "A calendar application using Akonadi to sync with external services (Nextcloud, GMail, ...)";
> -    homepage = "https://apps.kde.org/kalendar/";
> +    homepage = "https://apps.kde.org/merkuro/";

That should be fine as well, I mostly just noticed that link _not_ being correct :)
