From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.trafilatura: init at 1.6.3
Date: Mon, 24 Jul 2023 15:53:16 +0000
Message-ID: <244656.rc1272454194@nixpkgs.nixlore.dev>
In-Reply-To: <244656.patch.c0980c450417@nixpkgs.nixlore.dev>
References: <244656@nixpkgs.nixlore.dev> <244656.patch.c0980c450417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244656#discussion_r1272454194
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/justext/default.nix b/pkgs/development/python-modules/justext/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  propagatedBuildInputs = [
> +    lxml
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytest
> +    pytest-cov
> +    coverage

Coverage doesn't add value for us. Please patch it out. Check `charset-normalizer` for a hint.
