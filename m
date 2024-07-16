From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fluent-pygments: init at 1.0
Date: Tue, 16 Jul 2024 13:21:37 +0000
Message-ID: <255937.rc1679386593@nixpkgs.nixlore.dev>
In-Reply-To: <255937.patch.b50049c069b4@nixpkgs.nixlore.dev>
References: <255937@nixpkgs.nixlore.dev> <255937.patch.b50049c069b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255937#discussion_r1679386593
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-fluent/fluent-syntax.nix b/pkgs/development/python-modules/python-fluent/fluent-syntax.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  dependencies = [
> +    setuptools
> +    typing-extensions
> +  ];
> +
> +  pythonImportsCheck = [ "fluent.syntax" ];
> +

Could you enable tests with `pytestCheckHook`?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook-using-pytestcheckhook
