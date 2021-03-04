From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juno-theme: init at 0.0.1
Date: Thu, 04 Mar 2021 02:30:12 +0000
Message-ID: <114437.rc586996506@nixpkgs.nixlore.dev>
In-Reply-To: <114437.rc583781450@nixpkgs.nixlore.dev>
References: <114437@nixpkgs.nixlore.dev> <114437.rc583781450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114437#discussion_r586996506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/juno/default.nix b/pkgs/data/themes/juno/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "juno";
> +  version = "0.0.1";
> +
> +  srcs = [
> +    (fetchurl {
> +      url =
> +        "https://github.com/gvolpe/Juno/releases/download/${version}/Juno.tar.xz";

I usually use nixpkgs-fmt but it tends to add to many line breaks in lists. nixfmt tends to enforce 80 line length in sub optimal places.

And not nixfmt is not required but a good guidance.
