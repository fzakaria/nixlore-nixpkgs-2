From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maa-assistant-arknights: init at 5.2.0, maa-cli: init at 0.4.4
Date: Sun, 15 Oct 2023 15:08:45 +0000
Message-ID: <254916.rc1359894701@nixpkgs.nixlore.dev>
In-Reply-To: <254916@nixpkgs.nixlore.dev>
References: <254916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254916#discussion_r1359894701
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/MaaAssistantArknights/package.nix b/pkgs/by-name/ma/MaaAssistantArknights/package.nix
> @@ -0,0 +1,139 @@
> +# imitate https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=maa-assistant-arknights
> +
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +, cmake

Please follow the order in which these packages appear in this file.
