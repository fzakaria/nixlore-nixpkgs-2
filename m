From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape-extensions.applytransforms: 0.0.0+unstable=2021-05-11
Date: Fri, 25 Jun 2021 10:38:14 +0000
Message-ID: <128037.rc658668514@nixpkgs.nixlore.dev>
In-Reply-To: <128037.rc658640735@nixpkgs.nixlore.dev>
References: <128037@nixpkgs.nixlore.dev> <128037.rc658640735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128037#discussion_r658668514
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix b/pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, python3
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "inkscape-applytransforms";
> +  version = "0.0.0+unstable=2021-05-11";

Until there is a consensus, I would like to use a format that can be easily converted to whatever format automatically, when a consensus is established. That requires including more information than the current manual suggests.
