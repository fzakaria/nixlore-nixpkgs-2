From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode, vscodium: 1.73.1 -> 1.74.0
Date: Tue, 13 Dec 2022 21:44:21 +0000
Message-ID: <205080.rc1047782719@nixpkgs.nixlore.dev>
In-Reply-To: <205080.patch.6d9914617f5c@nixpkgs.nixlore.dev>
References: <205080@nixpkgs.nixlore.dev> <205080.patch.6d9914617f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205080#discussion_r1047782719
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
> @@ -46,12 +46,48 @@ let
> [...]
> +      updated = false;
> +      isPreReleaseVersion = false;
> +      installedTimestamp = 0;
> +      preRelease = false;
> +    };
> +  };
> +
> +  extensionJson = builtins.toJSON(map toExtensionJsonEntry vscodeExtensions);

Is there a reason not to leave a space here?
