From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmail, kontact: wrap external executable dependencies
Date: Tue, 22 Jun 2021 00:07:18 +0000
Message-ID: <127728.rc655785081@nixpkgs.nixlore.dev>
In-Reply-To: <127728.rc655783761@nixpkgs.nixlore.dev>
References: <127728@nixpkgs.nixlore.dev> <127728.rc655783761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127728#discussion_r655785081
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kmail.nix b/pkgs/applications/kde/kmail.nix
> @@ -96,15 +93,12 @@ mkDerivation {
> [...]
>      qtwebengine
> -    akonadi-import-wizard
> -    kaddressbook
> -    kleopatra
> -    pim-data-exporter
> -  ];
> +  ]
> +  ++ pimExternalApplications.kmailApplications;

I plan to run nixpkgs-fmt over this anyways, but sure I can include these changes already.
