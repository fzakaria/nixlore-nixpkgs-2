From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vscjava.vscode-gradle: init at 3.12.2022110200
Date: Thu, 09 Mar 2023 14:42:10 +0000
Message-ID: <199157.rc1131127384@nixpkgs.nixlore.dev>
In-Reply-To: <199157.patch.65041d46953f@nixpkgs.nixlore.dev>
References: <199157@nixpkgs.nixlore.dev> <199157.patch.65041d46953f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199157#discussion_r1131127384
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2703,6 +2703,18 @@ let
> [...]
> +          name = "vscjava";
> +          publisher = "vscode-gradle";
> +          version = "3.12.2022110200";
> +          sha256 = "sha256-9506wTeXw+MfsSQl9XZJ5gmPM9+wx39y0eGRhAkMhT8=";
> +        };
> +        meta = {
> +          license = lib.licenses.mit;
> +        };

Please also fill meta with missing parameters: downloadPage, homepage, changelog, description, etc.
