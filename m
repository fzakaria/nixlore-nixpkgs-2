From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] enochecker-test: init at 0.9.0
Date: Wed, 14 Jun 2023 17:43:22 +0000
Message-ID: <237770.rc1229967314@nixpkgs.nixlore.dev>
In-Reply-To: <237770.rc1229876073@nixpkgs.nixlore.dev>
References: <237770@nixpkgs.nixlore.dev> <237770.rc1229876073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237770#discussion_r1229967314
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/enochecker_test/default.nix b/pkgs/development/python-modules/enochecker_test/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    pytest
> +    requests
> +    tomli
> +    typish
> +    urllib3
> +  ];
> +
> +  doCheck = false;

Since it is not expected to be used as a library, it is best to do the former.
