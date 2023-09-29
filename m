From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pzip: init at 0.2.0
Date: Fri, 29 Sep 2023 08:55:18 +0000
Message-ID: <257498.rc1341095074@nixpkgs.nixlore.dev>
In-Reply-To: <257498.rc1338323213@nixpkgs.nixlore.dev>
References: <257498@nixpkgs.nixlore.dev> <257498.rc1338323213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257498#discussion_r1341095074
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pz/pzip/package.nix b/pkgs/by-name/pz/pzip/package.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, buildGo121Module

I don't think maintainers will recall this override in `all-packages.nix` if their packages are in `pkgs/by-name`, so making `buildGo121Module` explicit seems preferable to me. It's just a matter of taste, anyway.
