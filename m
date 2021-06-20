From: "maaslalani" <maaslalani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slides: init at 0.2.0
Date: Sun, 20 Jun 2021 03:06:38 +0000
Message-ID: <126299.rc654868343@nixpkgs.nixlore.dev>
In-Reply-To: <126299.rc648297431@nixpkgs.nixlore.dev>
References: <126299@nixpkgs.nixlore.dev> <126299.rc648297431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126299#discussion_r654868343
X-GitHub-Login: maaslalani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slides/default.nix b/pkgs/applications/misc/slides/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "slides";
> +    rev = "v${version}";
> +    sha256 = "0gsjq8866rdbhgl8nmawx3iqm4ww26xlnybwl16a4mwvwcai0min";
> +  };
> +
> +  vendorSha256 = "1wld36xi7ybl8k6m9kvszhrzr492k5yl87p5vc8vkx21bnblv1qp";
> +
> +  doCheck = false;

I updated the `checkInputs` to match what is expected on the tests for now and turned the checks back on.
