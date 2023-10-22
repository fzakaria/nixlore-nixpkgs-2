From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.django-pwa: init at 1.1.0
Date: Sun, 22 Oct 2023 15:08:33 +0000
Message-ID: <235422.rc1367921681@nixpkgs.nixlore.dev>
In-Reply-To: <235422.patch.03938279300e@nixpkgs.nixlore.dev>
References: <235422@nixpkgs.nixlore.dev> <235422.patch.03938279300e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235422#discussion_r1367921681
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-pwa/default.nix b/pkgs/development/python-modules/django-pwa/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
> +  propagatedBuildInputs = [
> +    django
> +  ];
> +

Could you please add pythonImportsCheck?
