From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: add templates to dolphin "create new" menu
Date: Sun, 01 May 2022 13:27:09 +0000
Message-ID: <170809.rc862475363@nixpkgs.nixlore.dev>
In-Reply-To: <170809.rc862438676@nixpkgs.nixlore.dev>
References: <170809@nixpkgs.nixlore.dev> <170809.rc862438676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170809#discussion_r862475363
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27629,6 +27629,7 @@ with pkgs;
>          kdeIntegration = true;
>          variant = "fresh";
>        });
> +    dolphinTemplates = true;

Oops, I mixed up things. The correct question is whether this should apply to both wrapped versions of LibreOffice
