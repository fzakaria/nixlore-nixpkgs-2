From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.appthreat-vulnerability-db: 4.0.4 -> 4.1.6
Date: Fri, 02 Dec 2022 19:28:08 +0000
Message-ID: <204139.rc1038461481@nixpkgs.nixlore.dev>
In-Reply-To: <204139@nixpkgs.nixlore.dev>
References: <204139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204139#discussion_r1038461481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
> @@ -69,18 +68,17 @@ buildPythonApplication rec {
>      pytestCheckHook
>    ];
>  
> +  # Wants to open a sqlite database, access the internet, etc

A sqlite database can be created with touch.
