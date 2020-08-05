From: "oyren" <oyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtg: init at 0.4.0 (Getting Things GNOME)
Date: Wed, 05 Aug 2020 09:14:54 +0000
Message-ID: <94686.rc465587845@nixpkgs.nixlore.dev>
In-Reply-To: <94686.rc465526907@nixpkgs.nixlore.dev>
References: <94686@nixpkgs.nixlore.dev> <94686.rc465526907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94686#discussion_r465587845
X-GitHub-Login: oyren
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

I could also remove `pkg-config`, at least it works fine for me without it. I'm not sure though, since @dasj19 had added it.
