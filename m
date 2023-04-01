From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mplus-outline-font: Add warning and fallback for deleted attribute
Date: Sat, 01 Apr 2023 23:47:49 +0000
Message-ID: <169420.rc1155213907@nixpkgs.nixlore.dev>
In-Reply-To: <169420.patch.54ade0ced4ba@nixpkgs.nixlore.dev>
References: <169420@nixpkgs.nixlore.dev> <169420.patch.54ade0ced4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169420#discussion_r1155213907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/mplus-outline-fonts/default.nix b/pkgs/data/fonts/mplus-outline-fonts/default.nix
> @@ -42,4 +42,6 @@ in {
>        license = licenses.ofl;
>      };
>    };
> +
> +  __toString = _: builtins.trace "'mplus-outline-fonts' is deprecated. Please pick either the legacy 'mplus-outline-fonts.osdnRelease' or the reworked and backward-incompatible 'mplus-outline-fonts.githubRelease'." osdnRelease.outPath; # Added 2022-04-20

This must be moved to aliases.nix
