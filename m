From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.djangorestframework-stubs: init at 3.14.2
Date: Fri, 18 Aug 2023 14:04:02 +0000
Message-ID: <247913.rc1298493167@nixpkgs.nixlore.dev>
In-Reply-To: <247913.patch.b938d093539d@nixpkgs.nixlore.dev>
References: <247913@nixpkgs.nixlore.dev> <247913.patch.b938d093539d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247913#discussion_r1298493167
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangorestframework-stubs/default.nix b/pkgs/development/python-modules/djangorestframework-stubs/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    mypy
> +  ];
> +
> +  checkInputs = [
> +    py
> +    pytest-mypy-plugins

These inputs should go to `nativeCheckInputs`.
