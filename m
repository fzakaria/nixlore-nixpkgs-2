From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juno-theme: init at 0.0.1
Date: Fri, 26 Feb 2021 17:03:34 +0000
Message-ID: <114437.rc583784498@nixpkgs.nixlore.dev>
In-Reply-To: <114437.rc583781450@nixpkgs.nixlore.dev>
References: <114437@nixpkgs.nixlore.dev> <114437.rc583781450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114437#discussion_r583784498
X-GitHub-Login: gvolpe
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

Is this a joke? :stuck_out_tongue_closed_eyes: I updated this after @humancalico 's suggestion to use `nixfmt`. Is `nixfmt` required or not? I honestly don't like it.
