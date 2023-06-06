From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargate: init at 21.11.5
Date: Tue, 06 Jun 2023 09:45:17 +0000
Message-ID: <145153.rc1219302913@nixpkgs.nixlore.dev>
In-Reply-To: <145153.patch.27e9a5e6958c@nixpkgs.nixlore.dev>
References: <145153@nixpkgs.nixlore.dev> <145153.patch.27e9a5e6958c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145153#discussion_r1219302913
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/stargate/default.nix b/pkgs/applications/audio/stargate/default.nix
> @@ -0,0 +1,167 @@
> [...]
> +      pyyaml
> +      wavefile
> +      wheel
> +    ]);
> +in
> +stdenv.mkDerivation rec {
> +  pname = "stargate";
> +  version = "21.11.6";

Latest version is [23.06.1](https://github.com/stargatedaw/stargate/releases/tag/release-23.06.1)
