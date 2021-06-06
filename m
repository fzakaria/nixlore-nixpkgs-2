From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hime: unstable-2020-06-27 -> 0.9.11
Date: Sun, 06 Jun 2021 01:34:34 +0000
Message-ID: <125888.rc646057758@nixpkgs.nixlore.dev>
In-Reply-To: <125888.patch.621cda44c924@nixpkgs.nixlore.dev>
References: <125888@nixpkgs.nixlore.dev> <125888.patch.621cda44c924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125888#discussion_r646057758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/hime/default.nix b/pkgs/tools/inputmethods/hime/default.nix
> @@ -1,27 +1,44 @@
> [...]
> +, qt5
> +, libXtst
> +, lib
> +, libchewing
> +, unixtools
> +, anthy
> +, enableChewing ? true
> +, enableAnthy ? true

Do we really need those options?
