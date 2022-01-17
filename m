From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-security-too: init at 4.1.2
Date: Mon, 17 Jan 2022 21:15:22 +0000
Message-ID: <155212.rc786291837@nixpkgs.nixlore.dev>
In-Reply-To: <155212.rc785541077@nixpkgs.nixlore.dev>
References: <155212@nixpkgs.nixlore.dev> <155212.rc785541077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155212#discussion_r786291837
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-security-too/default.nix b/pkgs/development/python-modules/flask-security-too/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +    cryptography
> +    pyqrcode
> +    phonenumbers
> +    bleach
> +  ];
> +
> +  disabledTests = [
> +    # needs mongomock, which isn't available in nixpkgs

I justed tested it with mongomock. It builds w/o removing any tests.
