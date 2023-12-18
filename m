From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lomiri.lomiri-download-manager: init at 0.1.2
Date: Mon, 18 Dec 2023 19:46:52 +0000
Message-ID: <245900.rc1430580554@nixpkgs.nixlore.dev>
In-Reply-To: <245900.patch.adfa9c95b2c0@nixpkgs.nixlore.dev>
References: <245900@nixpkgs.nixlore.dev> <245900.patch.adfa9c95b2c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245900#discussion_r1430580554
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix b/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +      name = "0004-lomiri-download-manager-Use-GNUInstallDirs-variables-for-more-install-destinations.patch";
> +      url = "https://gitlab.com/ubports/development/core/lomiri-download-manager/-/commit/5d40daf053de62150aa5ee618285e415d7d3f1c8.patch";
> +      hash = "sha256-r5fpiJkZkDsYX9fcX5JuPsE/qli9z5/DatmGJ9/QauU=";
> +    })
> +  ];
> +
> +  postPatch = ''
> +    # Patch cannot apply renames, only changes contents

```suggestion
    # fetchpatch strips renames
```
