From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.psd-tools: Unbreak package
Date: Tue, 16 Aug 2022 09:46:02 +0000
Message-ID: <186588.rc946559490@nixpkgs.nixlore.dev>
In-Reply-To: <186588.rc946545089@nixpkgs.nixlore.dev>
References: <186588@nixpkgs.nixlore.dev> <186588.rc946545089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186588#discussion_r946559490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aggdraw/default.nix b/pkgs/development/python-modules/aggdraw/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-w3HlnsHYB0R+HZOXtzygC2RST3gllPI7SYtwSCVXhTU=";
> +  };
> +
> +  checkInputs = [
> +    numpy
> +    pillow
> +    pytestCheckHook

But since we are using a custom checkPhase we are not using it.
