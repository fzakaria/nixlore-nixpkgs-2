From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmail: fix calling ext. applications
Date: Sat, 05 Jun 2021 23:43:40 +0000
Message-ID: <108824.rc646049480@nixpkgs.nixlore.dev>
In-Reply-To: <108824.rc646008398@nixpkgs.nixlore.dev>
References: <108824@nixpkgs.nixlore.dev> <108824.rc646008398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108824#discussion_r646049480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kmail.nix b/pkgs/applications/kde/kmail.nix
> @@ -19,13 +58,53 @@ mkDerivation {
> [...]
> +    qtscript
> +    qtwebengine
> +    akonadi-import-wizard
> +    kaddressbook
> +    kleopatra
> +    pim-data-exporter
>    ];
> +  outputs = [ "doc" "out" ];

The first one listed in outputs gets used by default. Most of the time it should be "out". There are some exceptions but they are not relevant for most contributions and I would need to look them up right now, too.
