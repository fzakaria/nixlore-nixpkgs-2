From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] evolution-data-server: generate GSettings patch as part of update script
Date: Mon, 05 Sep 2022 17:31:23 +0000
Message-ID: <189779.rc963067578@nixpkgs.nixlore.dev>
In-Reply-To: <189779.patch.33e3e60c0343@nixpkgs.nixlore.dev>
References: <189779@nixpkgs.nixlore.dev> <189779.patch.33e3e60c0343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189779#discussion_r963067578
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coccinelle/default.nix b/pkgs/development/tools/misc/coccinelle/default.nix
> @@ -25,6 +25,33 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/coccinelle/coccinelle/commit/6d5602aca8775c3c5c503939c3dcf0637649d09b.patch";
> +      sha256 = "NACf8joOOvN32H/sIfI+oqiT3289zXXQVVfXbRfbIe8=";
> +    })
> +
> +    # Exit with non-zero status on failure.
> +    (fetchpatch {
> +      url = "https://lore.kernel.org/cocci/20220904225006.3438769-1-jtojnar@gmail.com/raw";

This is not yet merged, see https://lore.kernel.org/cocci/alpine.DEB.2.22.394.2209050952300.2731@hadrien/T/#t.
