From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmail, kontact: wrap external executable dependencies
Date: Tue, 22 Jun 2021 00:03:51 +0000
Message-ID: <127728.rc655783795@nixpkgs.nixlore.dev>
In-Reply-To: <127728.patch.7838b517411b@nixpkgs.nixlore.dev>
References: <127728@nixpkgs.nixlore.dev> <127728.patch.7838b517411b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127728#discussion_r655783795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kontact.nix b/pkgs/applications/kde/kontact.nix
> @@ -19,5 +21,12 @@ mkDerivation {
>      kcmutils kcrash kdbusaddons kparts kwindowsystem
>      akonadi grantleetheme kontactinterface kpimtextedit
>      mailcommon libkdepim pimcommon
> -  ];
> +  ]
> +  ++ pimExternalApplications.kmailApplications;

```suggestion
  ] ++ pimExternalApplications.kmailApplications;
```
