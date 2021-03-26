From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmedcon: init at 0.21.0
Date: Fri, 26 Mar 2021 16:29:43 +0000
Message-ID: <115820.rc602432619@nixpkgs.nixlore.dev>
In-Reply-To: <115820.patch.275cc4e9c738@nixpkgs.nixlore.dev>
References: <115820@nixpkgs.nixlore.dev> <115820.patch.275cc4e9c738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115820#discussion_r602432619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/xmedcon/default.nix b/pkgs/applications/science/medicine/xmedcon/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  meta = with lib; {
> +    description = "An open source toolkit for medical image conversion ";
> +    homepage = "https://xmedcon.sourceforge.io/Main/HomePage";
> +    license = licenses.lgpl2Plus;
> +    maintainers = with maintainers; [ arianvp flokli ];
> +    platforms = with platforms; [ darwin linux ];

That could be simplified to unix.
