From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rauth: init at 0.7.2
Date: Mon, 17 Jul 2023 05:03:21 +0000
Message-ID: <242558.rc1264867037@nixpkgs.nixlore.dev>
In-Reply-To: <242558.rc1261132097@nixpkgs.nixlore.dev>
References: <242558@nixpkgs.nixlore.dev> <242558.rc1261132097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242558#discussion_r1264867037
X-GitHub-Login: blaggacao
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

`mock` & `nose` where in fact [still necessary](https://github.com/NixOS/nixpkgs/compare/bb60250fa9142e184d9893b23520adb1d0cc01fe..27344c890fe0e4462daaf9959ca22aede8f4c771)
