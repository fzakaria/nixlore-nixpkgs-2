From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: assorted KDE-related updates and cleanups
Date: Sat, 18 Mar 2023 15:02:57 +0000
Message-ID: <221839.rc1141031595@nixpkgs.nixlore.dev>
In-Reply-To: <221839.patch.81a72db597d1@nixpkgs.nixlore.dev>
References: <221839@nixpkgs.nixlore.dev> <221839.patch.81a72db597d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221839#discussion_r1141031595
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/akonadi-contacts.nix b/pkgs/applications/kde/akonadi-contacts.nix
> @@ -16,10 +16,10 @@ mkDerivation {
> [...]
>      qtwebengine
> -    grantlee grantleetheme
> +    grantlee
>      kcmutils kdbusaddons ki18n kiconthemes kio kitemmodels ktextwidgets prison
>      akonadi-mime kcontacts kmime libkleo
>    ];
> -  propagatedBuildInputs = [ akonadi ];
> +  propagatedBuildInputs = [ akonadi grantleetheme ];

I can't find out why we this would be required. Also another package is already propagating grantleetheme
