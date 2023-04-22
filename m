From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: remove Guile bindings, guile-gnutls: init at 3.7.11
Date: Sat, 22 Apr 2023 20:36:19 +0000
Message-ID: <227463.rc1174460564@nixpkgs.nixlore.dev>
In-Reply-To: <227463.patch.14b362eb2272@nixpkgs.nixlore.dev>
References: <227463@nixpkgs.nixlore.dev> <227463.patch.14b362eb2272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227463#discussion_r1174460564
X-GitHub-Login: SuperSandro2000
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

Do you mean everything that is gnu *and* linux? Right now this means everything under gnu and linux, so even linux that are none gnu.
