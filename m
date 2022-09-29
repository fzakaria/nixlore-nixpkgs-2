From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novnc: correctly install and point to `websockify`
Date: Thu, 29 Sep 2022 01:42:20 +0000
Message-ID: <188901.rc982990396@nixpkgs.nixlore.dev>
In-Reply-To: <188901.patch.13cc17cc53ea@nixpkgs.nixlore.dev>
References: <188901@nixpkgs.nixlore.dev> <188901.patch.13cc17cc53ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188901#discussion_r982990396
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/novnc/default.nix b/pkgs/applications/networking/novnc/default.nix
> @@ -11,6 +11,13 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-Z+bks7kcwj+Z3uf/t0u25DnGOM60QhSH6uuoIi59jqU=";
>    };
>  
> +  patches = with pkgs.python3Packages; [

You could merely use `python3.pkgs` here...
