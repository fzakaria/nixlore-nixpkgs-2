From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rauth: init at 0.7.2
Date: Wed, 12 Jul 2023 12:49:49 +0000
Message-ID: <242558.rc1261132097@nixpkgs.nixlore.dev>
In-Reply-To: <242558.patch.57e49fa10572@nixpkgs.nixlore.dev>
References: <242558@nixpkgs.nixlore.dev> <242558.patch.57e49fa10572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242558#discussion_r1261132097
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rauth/default.nix b/pkgs/development/python-modules/rauth/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    mock
> +    coverage
> +    flake8
> +    nose
> +    pycrypto
> +    yanc

The test will pass without anything but pycrypto, I guess.
