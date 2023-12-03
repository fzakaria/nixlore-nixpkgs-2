From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Sun, 03 Dec 2023 10:49:05 +0000
Message-ID: <228099.rc1413046342@nixpkgs.nixlore.dev>
In-Reply-To: <228099.rc1412885479@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.rc1412885479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1413046342
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kurbopy/default.nix b/pkgs/development/python-modules/kurbopy/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  doCheck = true;
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    unzip
> +  ];
> +  preCheck = ''
> +    unzip -o $dist/*.whl

The PR should be ready after issue https://github.com/NixOS/nixpkgs/issues/255262 is mentioned.
