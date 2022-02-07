From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] add: quantlib 1.25
Date: Mon, 07 Feb 2022 20:19:18 +0000
Message-ID: <158504.rc801025169@nixpkgs.nixlore.dev>
In-Reply-To: <158504.r875201962@nixpkgs.nixlore.dev>
References: <158504@nixpkgs.nixlore.dev> <158504.r875201962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158504#discussion_r801025169
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quantlib/default.nix b/pkgs/development/libraries/quantlib/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "quantlib";
> +  version = "1.25";
> +
> +  src = fetchFromGitHub {
> +    owner = "lballabio";
> +    repo = "QuantLib";
> +    rev = "QuantLib-v${version}";
> +    fetchSubmodules = true;

Why are submodules needed
