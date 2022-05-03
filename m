From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: add templates to dolphin "create new" menu
Date: Tue, 03 May 2022 12:10:04 +0000
Message-ID: <170809.rc863707499@nixpkgs.nixlore.dev>
In-Reply-To: <170809.rc862438676@nixpkgs.nixlore.dev>
References: <170809@nixpkgs.nixlore.dev> <170809.rc862438676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170809#discussion_r863707499
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27629,6 +27629,7 @@ with pkgs;
>          kdeIntegration = true;
>          variant = "fresh";
>        });
> +    dolphinTemplates = true;

Oh, yeah why not. My initial idea was that people who are using dolphin are most likely use choosing libreoffice-qt over libreoffice. But it won't hurt to have it enabled by default
