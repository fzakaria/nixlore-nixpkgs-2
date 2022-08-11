From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colemak-dh: init at unstable-2022-08-07
Date: Thu, 11 Aug 2022 20:10:42 +0000
Message-ID: <185664.rc943895066@nixpkgs.nixlore.dev>
In-Reply-To: <185664.patch.46a27a657237@nixpkgs.nixlore.dev>
References: <185664@nixpkgs.nixlore.dev> <185664.patch.46a27a657237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185664#discussion_r943895066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/colemak-dh/default.nix b/pkgs/data/misc/colemak-dh/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner = "ColemakMods";
> +    repo  = "mod-dh";
> +    rev = "e846a5bd24d59ed15ba70b3a9d5363a38ca51d09";
> +    sha256  = "sha256-RFOpN+tIMfakb7AZN0ock9eq2mytvL0DWedvQV67+ks=";
> +    sparseCheckout = "console";
> +  };
> +
> +  nativeBuildInputs = [ gzip ];

Isn't that in stdenv?
