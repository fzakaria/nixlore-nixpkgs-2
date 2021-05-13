From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-client: fix build
Date: Thu, 13 May 2021 18:14:53 +0000
Message-ID: <122506.rc632007131@nixpkgs.nixlore.dev>
In-Reply-To: <122506.rc631992119@nixpkgs.nixlore.dev>
References: <122506@nixpkgs.nixlore.dev> <122506.rc631992119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122506#discussion_r632007131
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seafile-client/default.nix b/pkgs/applications/networking/seafile-client/default.nix
> @@ -13,6 +13,15 @@ mkDerivation rec {
>      sha256 = "2vV+6ZXjVg81JVLfWeD0UK+RdmpBxBU2Ozx790WFSyw=";
>    };
>  
> +  patches = [
> +    # Fix #122505

Done
