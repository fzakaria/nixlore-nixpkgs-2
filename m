From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arpa2common: init at 2.2.14
Date: Fri, 20 Aug 2021 19:39:12 +0000
Message-ID: <134965.rc693178632@nixpkgs.nixlore.dev>
In-Reply-To: <134965.patch.d4e53dacfa76@nixpkgs.nixlore.dev>
References: <134965@nixpkgs.nixlore.dev> <134965.patch.d4e53dacfa76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134965#discussion_r693178632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arpa2common/default.nix b/pkgs/development/libraries/arpa2common/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    longDescription = ''
> +      The ARPA2 Common Library package offers elementary services that can
> +      benefit many software packages.  They are designed to be easy to
> +      include, with a minimum of dependencies.  At the same time, they were
> +      designed with the InternetWide Architecture in mind, thus helping to
> +      liberate users.
> +    '';
> +    maintainers = with lib.maintainers; [ fufexan ];

Missing license.
