From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.5.1 -> 3.6.0
Date: Mon, 09 Jan 2023 14:36:53 +0000
Message-ID: <209564.rc1064708914@nixpkgs.nixlore.dev>
In-Reply-To: <209564.patch.f43cd3743fe3@nixpkgs.nixlore.dev>
References: <209564@nixpkgs.nixlore.dev> <209564.patch.f43cd3743fe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209564#discussion_r1064708914
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -145,7 +145,7 @@ let
>        # --version`), as well as the local documentation for all builtins (and
>        # maybe other things).
>        url = "https://github.com/fish-shell/fish-shell/releases/download/${version}/${pname}-${version}.tar.xz";
> -      sha256 = "sha256-ptRbPcWkXdMXcuf439/sq8BjmG6PZ9YL18pgzIHbaSg=";
> +      hash = "sha512-oR6nYa2s4C73+IsliTMoAFzvB/ktNi+8eUVA3KJunPyXCHjQMSyuvRnWRIPp88PiStbCffziZNF3+T1lx+9plg==";

A bit weird you used the sha512, but alright...
