From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seer: init at 1.7
Date: Fri, 15 Jul 2022 08:04:25 +0000
Message-ID: <181470.rc921919123@nixpkgs.nixlore.dev>
In-Reply-To: <181470.rc921706964@nixpkgs.nixlore.dev>
References: <181470@nixpkgs.nixlore.dev> <181470.rc921706964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181470#discussion_r921919123
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/seer/default.nix b/pkgs/development/tools/misc/seer/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "epasveer";
> +    repo = "seer";
> +    rev = "v${version}";
> +    sha256 = "sha256-/EuXit1kHW2cdqa5BJEj29Wu3WafVZb6DpPnIg2tDP0=";
> +  };
> +
> +  sourceRoot = "source/src";

I have not tried that, mostly because in-source builds are considered bad form in CMake projects. The package builds anyway so I can make this change.
