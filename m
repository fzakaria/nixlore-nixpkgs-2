From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: remove Guile bindings, guile-gnutls: init at 3.7.11
Date: Mon, 24 Apr 2023 09:49:50 +0000
Message-ID: <227463.rc1175046908@nixpkgs.nixlore.dev>
In-Reply-To: <227463.rc1174460564@nixpkgs.nixlore.dev>
References: <227463@nixpkgs.nixlore.dev> <227463.rc1174460564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227463#discussion_r1175046908
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gnutls/default.nix b/pkgs/development/guile-modules/guile-gnutls/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.com/gnutls/guile/";
> +    description = "Guile bindings for GnuTLS library";
> +    license = licenses.lgpl21Plus;
> +    maintainers = with maintainers; [ foo-dogsquared ];
> +    platforms = platforms.gnu ++ platforms.linux;

I meant everything that is Linux. I just copied some other Guile module package and forgot to change it.
