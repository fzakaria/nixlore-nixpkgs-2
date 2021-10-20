From: "GKasparov" <GKasparov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] picom-next: init at vNext
Date: Wed, 20 Oct 2021 00:27:44 +0000
Message-ID: <142171.rc732332295@nixpkgs.nixlore.dev>
In-Reply-To: <142171.rc731844271@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev> <142171.rc731844271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171#discussion_r732332295
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/picom-tryone/default.nix b/pkgs/applications/window-managers/picom-tryone/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +  version = "8.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "tryone144";
> +    repo = "picom";
> +    rev = "5e0215abab83f11628703bfd279d618bca4ce5ef";
> +    sha256 = "1ajv396p5421clwzm3am08gcp9nqqrwp2v92g6n0vwxqnx7c2di8";
> +    fetchSubmodules = true;

Adjusted.
