From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cairocffi: 1.1.0 -> 1.2.0
Date: Sun, 07 Mar 2021 02:57:04 +0000
Message-ID: <115305.rc588963138@nixpkgs.nixlore.dev>
In-Reply-To: <115305.patch.d1dc02322ae1@nixpkgs.nixlore.dev>
References: <115305@nixpkgs.nixlore.dev> <115305.patch.d1dc02322ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115305#discussion_r588963138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cairocffi/default.nix b/pkgs/development/python-modules/cairocffi/default.nix
> @@ -12,15 +12,16 @@
>  , glibcLocales
>  , cairo
>  , cffi
> +, numpy

Does this break 0.9? Can that version maybe be removed?
