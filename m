From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colemak-dh: init at unstable-2022-08-07
Date: Thu, 11 Aug 2022 20:13:45 +0000
Message-ID: <185664.rc943897183@nixpkgs.nixlore.dev>
In-Reply-To: <185664.rc943894815@nixpkgs.nixlore.dev>
References: <185664@nixpkgs.nixlore.dev> <185664.rc943894815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185664#discussion_r943897183
X-GitHub-Login: subterfugue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/colemak-dh/default.nix b/pkgs/data/misc/colemak-dh/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    name = "${pname}-${version}";
> +
> +    owner = "ColemakMods";
> +    repo  = "mod-dh";
> +    rev = "e846a5bd24d59ed15ba70b3a9d5363a38ca51d09";
> +    sha256  = "sha256-RFOpN+tIMfakb7AZN0ock9eq2mytvL0DWedvQV67+ks=";
> +    sparseCheckout = "console";

The only part I need of the repository is the `console` directory, I believe it simplifies building the package. Is using sparse checkout bad in the scenario?
