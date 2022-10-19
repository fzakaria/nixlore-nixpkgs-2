From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bossa-arduino: init at 1.9.1-arduino2
Date: Wed, 19 Oct 2022 21:28:53 +0000
Message-ID: <186759.rc999950184@nixpkgs.nixlore.dev>
In-Reply-To: <186759.patch.4eb9655f71b5@nixpkgs.nixlore.dev>
References: <186759@nixpkgs.nixlore.dev> <186759.patch.4eb9655f71b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186759#discussion_r999950184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/bossa/arduino.nix b/pkgs/development/embedded/bossa/arduino.nix
> @@ -0,0 +1,12 @@
> [...]
> +bossa.overrideAttrs (attrs: rec {
> +  version = "1.9.1-arduino2";
> +  src = fetchFromGitHub {
> +    owner = "arduino";
> +    repo = "BOSSA";
> +    rev = version;
> +    sha256 = "sha256-sBJ6QMd7cTClDnGCeOU0FT6IczEjqqRxCD7kef5GuY8=";
> +    nativeBuildInputs = attrs.nativeBuildInputs ++ [ git ];

That line is strange, why do we need that?
