From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtimelog: fix and update to latest master
Date: Wed, 28 Dec 2022 23:33:12 +0000
Message-ID: <197545.rc1058649621@nixpkgs.nixlore.dev>
In-Reply-To: <197545.patch.09a27f5647e4@nixpkgs.nixlore.dev>
References: <197545@nixpkgs.nixlore.dev> <197545.patch.09a27f5647e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197545#discussion_r1058649621
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gtimelog/default.nix b/pkgs/development/python-modules/gtimelog/default.nix
> @@ -1,27 +1,43 @@
> [...]
> +, libsoup
> +, pango
>  }:
> -
>  buildPythonPackage rec {
>    pname = "gtimelog";
> -  version = "unstable-2020-05-16";
> +  version = "git-2022-10-28";

By [convention](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming), it's `unstable-` for non tagged releases. But it's fine for me.
