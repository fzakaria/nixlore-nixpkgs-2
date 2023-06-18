From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blueprint-compiler: 0.6.0 -> 0.8.1
Date: Sun, 18 Jun 2023 19:19:26 +0000
Message-ID: <238303.rc1233362874@nixpkgs.nixlore.dev>
In-Reply-To: <238303.rc1233362598@nixpkgs.nixlore.dev>
References: <238303@nixpkgs.nixlore.dev> <238303.rc1233362598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238303#discussion_r1233362874
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -1,23 +1,30 @@
> -{ fetchFromGitLab
> +{ dbus
> +, diffutils
> +, fetchFromGitLab
> +, gcc
> +, gnat

`nixpkgs-hammering` can warn you. Maybe some other linters can remove them as well.
