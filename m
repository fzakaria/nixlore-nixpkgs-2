From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lomiri.lomiri-download-manager: init at 0.1.2
Date: Mon, 18 Dec 2023 20:21:25 +0000
Message-ID: <245900.rc1430609168@nixpkgs.nixlore.dev>
In-Reply-To: <245900.rc1430570618@nixpkgs.nixlore.dev>
References: <245900@nixpkgs.nixlore.dev> <245900.rc1430570618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245900#discussion_r1430609168
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix b/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +    # Remove when version > 0.1.2
> +    (fetchpatch {
> +      name = "0001-lomiri-download-manager-Make-documentation-build-optional.patch";
> +      url = "https://gitlab.com/ubports/development/core/lomiri-download-manager/-/commit/32d7369714c01bd425af9c6de5bdc04399a12e0a.patch";
> +      hash = "sha256-UztcBAAFXDX2j0X5D3kMp9q0vFm3/PblUAKPJ5nZyiY=";
> +    })
> +
> +    # Make documentation building optional

Copy-pasting mistake yeah, will fix.

Edit:

> and `name` clearly explains what the patch does anyway

Do you want me to remove this from all of the `fetchpatch`es?
