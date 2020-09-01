From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xtreme-Download-Manager: init at 7.2.11
Date: Tue, 01 Sep 2020 10:08:53 +0000
Message-ID: <96861.rc481025277@nixpkgs.nixlore.dev>
In-Reply-To: <96861.rc480476232@nixpkgs.nixlore.dev>
References: <96861@nixpkgs.nixlore.dev> <96861.rc480476232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96861#discussion_r481025277
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xtreme-download-manager/default.nix b/pkgs/applications/networking/xtreme-download-manager/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, maven
> +, makeWrapper
> +}:
> +
> +let
> +  mvn2nix = import
> +    (fetchTarball "https://github.com/fzakaria/mvn2nix/archive/master.tar.gz")
> +    { };

Fixed.
