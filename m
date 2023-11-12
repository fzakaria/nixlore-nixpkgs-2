From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spip: init at unstable-2023-04-19
Date: Sun, 12 Nov 2023 21:35:02 +0000
Message-ID: <247476.rc1390486836@nixpkgs.nixlore.dev>
In-Reply-To: <247476.rc1378765285@nixpkgs.nixlore.dev>
References: <247476@nixpkgs.nixlore.dev> <247476.rc1378765285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247476#discussion_r1390486836
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/spip/default.nix b/pkgs/applications/science/biology/spip/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    sha256 = "sha256-mQMMZVN1byXMYjFoRdezmoZtnhUur2CHOP/j/pmw8as=";
> +  };
> +
> +in
> +
> +stdenv.mkDerivation {
> +  pname = "spip";
> +  version = "unstable-2022-11-21";

All tests were run using the version available at that time. I've updated it to the latest version.
