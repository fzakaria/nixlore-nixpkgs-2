From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fluent-pygments: init at 1.0
Date: Tue, 16 Jul 2024 17:01:36 +0000
Message-ID: <255937.rc1679764016@nixpkgs.nixlore.dev>
In-Reply-To: <255937.rc1679386593@nixpkgs.nixlore.dev>
References: <255937@nixpkgs.nixlore.dev> <255937.rc1679386593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255937#discussion_r1679764016
X-GitHub-Login: GetPsyched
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

Oh, I totally missed the tests. Thanks, I've updated this.
