From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 19 Sep 2023 08:04:18 +0000
Message-ID: <249464.rc1329732170@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305962133@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305962133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1329732170
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/packages/kikit.nix b/pkgs/applications/science/electronics/kicad/packages/kikit.nix
> @@ -0,0 +1,45 @@
> [...]
> +  targetSpec = targetSpecs.${package};
> +in
> +stdenv.mkDerivation {
> +  name = "kicadpackage-${package}";
> +  inherit (kikit) src version;
> +
> +  nativeBuildInputs = [ python bc zip ];
> +  propagatedBuildInputs = [ kikit ];

Marking resolved. Please reopen if you have any questions.
