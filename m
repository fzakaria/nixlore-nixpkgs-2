From: "MaskedBelgian" <MaskedBelgian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deepl: init at 1.13.0
Date: Fri, 07 Apr 2023 05:47:14 +0000
Message-ID: <216937.rc1160452593@nixpkgs.nixlore.dev>
In-Reply-To: <216937.rc1160342006@nixpkgs.nixlore.dev>
References: <216937@nixpkgs.nixlore.dev> <216937.rc1160342006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216937#discussion_r1160452593
X-GitHub-Login: MaskedBelgian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepl/default.nix b/pkgs/development/python-modules/deepl/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    requests
> +  ];
> +
> +  # Requires internet access and an API key
> +  doCheck = false;
> +

Nice tips, thank your.
