From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cypress.tests.example: init, jsonplaceholder: init
Date: Wed, 30 Jun 2021 22:57:46 +0000
Message-ID: <128799.rc661862794@nixpkgs.nixlore.dev>
In-Reply-To: <128799.patch.9332afa7d301@nixpkgs.nixlore.dev>
References: <128799@nixpkgs.nixlore.dev> <128799.patch.9332afa7d301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128799#discussion_r661862794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -1,4 +1,20 @@
> [...]
> +  mesa,
> +  nss,
> +  stdenv,
> +  udev,
> +  unzip,
> +  wrapGAppsHook,
> +  xorg,
> +}:

Those inputs are formated wrong.
