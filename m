From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slides: init at 0.2.0
Date: Wed, 09 Jun 2021 22:05:05 +0000
Message-ID: <126299.rc648715932@nixpkgs.nixlore.dev>
In-Reply-To: <126299.patch.1ddb51fd01ee@nixpkgs.nixlore.dev>
References: <126299@nixpkgs.nixlore.dev> <126299.patch.1ddb51fd01ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126299#discussion_r648715932
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slides/default.nix b/pkgs/applications/misc/slides/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "0gsjq8866rdbhgl8nmawx3iqm4ww26xlnybwl16a4mwvwcai0min";
> +  };
> +
> +  vendorSha256 = "1wld36xi7ybl8k6m9kvszhrzr492k5yl87p5vc8vkx21bnblv1qp";
> +
> +  doCheck = true;
> +
> +  buildFlagsArray = [ "-ldflags= -s -w -X=main.Version=${version}" ];

You could use `ldflags = [];`. Was added recently (https://github.com/NixOS/nixpkgs/pull/125520).
