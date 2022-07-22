From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monai: init at 0.9.0
Date: Fri, 22 Jul 2022 04:24:55 +0000
Message-ID: <182263.rc927277532@nixpkgs.nixlore.dev>
In-Reply-To: <182263.rc927235452@nixpkgs.nixlore.dev>
References: <182263@nixpkgs.nixlore.dev> <182263.rc927235452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182263#discussion_r927277532
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monai/default.nix b/pkgs/development/python-modules/monai/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Project-MONAI";
> +    repo = "MONAI";
> +    rev = "${version}";
> +    sha256 = "sha256-HxW9WYxt2a7fS9/1E9DtiH+SCTTJoxYBfgZqskYdcvI=";
> +  };
> +
> +  patchPhase = ''

Fixed.
