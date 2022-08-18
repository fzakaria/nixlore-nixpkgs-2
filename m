From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lizard: init at 1.17.10
Date: Thu, 18 Aug 2022 07:43:18 +0000
Message-ID: <187155.rc948760814@nixpkgs.nixlore.dev>
In-Reply-To: <187155.patch.9172d3b2de23@nixpkgs.nixlore.dev>
References: <187155@nixpkgs.nixlore.dev> <187155.patch.9172d3b2de23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187155#discussion_r948760814
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lizard/default.nix b/pkgs/development/python-modules/lizard/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "1p2s0wx1l75dsljiyvars7xlljzs1mipm8jaby5y4jvjck6qmmv2";
> +  };
> +
> +  pythonImportsCheck = [
> +    "lizard"
> +  ];
> +
> +  doCheck = false;

The repo seems to contain [tests](https://github.com/terryyin/lizard/tree/master/test).
