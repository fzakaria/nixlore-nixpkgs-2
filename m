From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chispa: init at 0.8.3
Date: Fri, 18 Feb 2022 16:19:36 +0000
Message-ID: <160387.rc810148030@nixpkgs.nixlore.dev>
In-Reply-To: <160387.rc810143080@nixpkgs.nixlore.dev>
References: <160387@nixpkgs.nixlore.dev> <160387.rc810143080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160387#discussion_r810148030
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chispa/default.nix b/pkgs/development/python-modules/chispa/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    repo = "chispa";
> +    owner = "MrPowers";
> +    rev = "v${version}";
> +    sha256 = "sha256-dKiBdJNnPAJQp4OPtUjBPMqZSLNCDhfQ6OwJyHtvTrw=";
> +  };
> +
> +  nativeBuildInputs = [ poetry ];

I get the exact problem described here: https://github.com/NixOS/nixpkgs/issues/103325

Can I keep `poetry` instead?
