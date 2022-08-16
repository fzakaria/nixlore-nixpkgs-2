From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.psd-tools: Unbreak package
Date: Tue, 16 Aug 2022 09:36:24 +0000
Message-ID: <186588.rc946550158@nixpkgs.nixlore.dev>
In-Reply-To: <186588.rc946545089@nixpkgs.nixlore.dev>
References: <186588@nixpkgs.nixlore.dev> <186588.rc946545089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186588#discussion_r946550158
X-GitHub-Login: onny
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

Oh I thought pytestCheckHook should be prefered in any case?
