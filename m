From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygame-gui: init at 0.5.7
Date: Wed, 21 Jul 2021 14:22:21 +0000
Message-ID: <130328.rc674020087@nixpkgs.nixlore.dev>
In-Reply-To: <130328.rc674015293@nixpkgs.nixlore.dev>
References: <130328@nixpkgs.nixlore.dev> <130328.rc674015293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130328#discussion_r674020087
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame-gui/default.nix b/pkgs/development/python-modules/pygame-gui/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pygame-gui";
> +  version = "0.5.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "MyreMylar";
> +    repo = "pygame_gui";
> +    rev = "v_057";

Done
