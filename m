From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape-extensions.applytransforms: 0.0.0+unstable=2021-05-11
Date: Fri, 25 Jun 2021 17:09:54 +0000
Message-ID: <128037.rc658916399@nixpkgs.nixlore.dev>
In-Reply-To: <128037.rc658640735@nixpkgs.nixlore.dev>
References: <128037@nixpkgs.nixlore.dev> <128037.rc658640735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128037#discussion_r658916399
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

As written, it can be also interpreted as `pname = "inkscape-applytransforms-unstable"; version = "2021-05-11"`. In fact that is the correct interpretation according to Eelco IIRC. But at this moment, the section does not know about `pname` and thus is ambiguously written.
