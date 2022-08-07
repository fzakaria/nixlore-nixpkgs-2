From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.heatshrink2: init at 0.11.0
Date: Sun, 07 Aug 2022 12:01:05 +0000
Message-ID: <182185.rc939656149@nixpkgs.nixlore.dev>
In-Reply-To: <182185.rc939588371@nixpkgs.nixlore.dev>
References: <182185@nixpkgs.nixlore.dev> <182185.rc939588371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182185#discussion_r939656149
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/heatshrink2/default.nix b/pkgs/development/python-modules/heatshrink2/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +let
> +  pname = "heatshrink2";
> +  version = "0.11.0";
> +
> +in
> +buildPythonPackage {
> +  inherit pname version;

I prefer creating a `let` block over using recursive attrsets.
It's more syntactically honest.
