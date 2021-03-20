From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmedcon: init at 0.21.0
Date: Sat, 20 Mar 2021 20:37:29 +0000
Message-ID: <115820.rc598157014@nixpkgs.nixlore.dev>
In-Reply-To: <115820.rc591844070@nixpkgs.nixlore.dev>
References: <115820@nixpkgs.nixlore.dev> <115820.rc591844070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115820#discussion_r598157014
X-GitHub-Login: flokli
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
> +    platforms = platforms.linux;

I added it to platforms, PTAL.
