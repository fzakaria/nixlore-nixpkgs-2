From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secretscanner: init at 20210214-42a38f9
Date: Mon, 15 Feb 2021 07:49:49 +0000
Message-ID: <113145.rc575995009@nixpkgs.nixlore.dev>
In-Reply-To: <113145.rc575906770@nixpkgs.nixlore.dev>
References: <113145@nixpkgs.nixlore.dev> <113145.rc575906770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113145#discussion_r575995009
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/secretscanner/default.nix b/pkgs/tools/security/secretscanner/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "0yga71f7bx5a3hj5agr88pd7j8jnxbwqm241fhrvv8ic4sx0mawg";
> +  };
> +
> +  vendorSha256 = "0b7qa83iqnigihgwlqsxi28n7d9h0dk3wx1bqvhn4k01483cipsd";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  propagatedBuildInputs = [ hyperscan ];

It looks like that it's not needed during runtime. Thus only linked.

Thanks for the feedback.
