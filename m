From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape-extensions.applytransforms: 0.0.0+unstable=2021-05-11
Date: Fri, 25 Jun 2021 10:42:44 +0000
Message-ID: <128037.rc658670803@nixpkgs.nixlore.dev>
In-Reply-To: <128037.rc658640441@nixpkgs.nixlore.dev>
References: <128037@nixpkgs.nixlore.dev> <128037.rc658640441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128037#discussion_r658670803
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inkex/default.nix b/pkgs/development/python-modules/inkex/default.nix
> @@ -0,0 +1,43 @@
> +{
> +  buildPythonPackage,
> +  pkgs,

Yup, this was remnant from when I defined it in `python-modules.nix`.
