From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] curl: update build configuration
Date: Mon, 10 Jan 2022 18:26:19 +0000
Message-ID: <145610.rc781443374@nixpkgs.nixlore.dev>
In-Reply-To: <145610.patch.507301b3573d@nixpkgs.nixlore.dev>
References: <145610@nixpkgs.nixlore.dev> <145610.patch.507301b3573d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145610#discussion_r781443374
X-GitHub-Login: c0bw3b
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

@Izorkin does this removes the man page for all curl variants?
