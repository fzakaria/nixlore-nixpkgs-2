From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] curl: update build configuration
Date: Mon, 10 Jan 2022 18:28:49 +0000
Message-ID: <145610.rc781446244@nixpkgs.nixlore.dev>
In-Reply-To: <145610.rc781443374@nixpkgs.nixlore.dev>
References: <145610@nixpkgs.nixlore.dev> <145610.rc781443374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145610#discussion_r781446244
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -89,23 +105,28 @@ stdenv.mkDerivation rec {
>    '';
>  
>    configureFlags = [
> +      # Build without manual
> +      "--disable-manual"

Command `man curl` works.
