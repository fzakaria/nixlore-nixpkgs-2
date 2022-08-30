From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayest-workstyle: init at 1.3.0
Date: Tue, 30 Aug 2022 17:56:43 +0000
Message-ID: <188994.rc958776803@nixpkgs.nixlore.dev>
In-Reply-To: <188994.rc958772130@nixpkgs.nixlore.dev>
References: <188994@nixpkgs.nixlore.dev> <188994.rc958772130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188994#discussion_r958776803
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/swayest-workstyle.nix b/pkgs/applications/window-managers/sway/swayest-workstyle.nix
> @@ -0,0 +1,28 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "swayest-workstyle";
> +  version = "1.2.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "Lyr-7D1h";
> +    repo = "swayest_workstyle";
> +    rev = "9bf5b3e5998d1b21b0ad49eece26b388be7960ef";

Good call.
