From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtg: init at 0.4.0 (Getting Things GNOME)
Date: Wed, 05 Aug 2020 07:25:46 +0000
Message-ID: <94686.rc465526907@nixpkgs.nixlore.dev>
In-Reply-To: <94686.patch.bca02ca6862d@nixpkgs.nixlore.dev>
References: <94686@nixpkgs.nixlore.dev> <94686.patch.bca02ca6862d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94686#discussion_r465526907
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gtg/default.nix b/pkgs/applications/office/gtg/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      sha256 = "14gxgg4nl0ki3dn913041jpyfhxsj90fkd55z6mmpyklhr8mwss1";
> +  };
> +
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkgconfig

In new expressions, `pkg-config` should be used instead of the `pkgconfig` alias.
