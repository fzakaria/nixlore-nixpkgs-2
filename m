From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Sat, 25 Dec 2021 21:31:50 +0000
Message-ID: <152113.rc775171748@nixpkgs.nixlore.dev>
In-Reply-To: <152113.patch.36e9995603c6@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev> <152113.patch.36e9995603c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#discussion_r775171748
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -0,0 +1,169 @@
> [...]
> +
> +          nativeBuildInputs = [ curl ];
> +
> +          # ENV VARS
> +          SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +
> +          DOWNLOADID = "46b47253f7974ba0a0e5ba7bc66786f2";
> +          REFERID = "7421f21592e34ea3ab84b448ab51a666";

Updated REFERID=8117e283c9434517ab20fe8cb4c9e224
