From: "maaslalani" <maaslalani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slides: init at 0.2.0
Date: Wed, 09 Jun 2021 13:56:23 +0000
Message-ID: <126299.rc648327841@nixpkgs.nixlore.dev>
In-Reply-To: <126299.rc648297431@nixpkgs.nixlore.dev>
References: <126299@nixpkgs.nixlore.dev> <126299.rc648297431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126299#discussion_r648327841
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

Sorry, I don't think there was a reason. I enabled it, thanks!
