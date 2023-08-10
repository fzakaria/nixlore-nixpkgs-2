From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Offlineimap passthru.tests.version and meta.mainProgram
Date: Thu, 10 Aug 2023 07:05:13 +0000
Message-ID: <248175.rc1289654287@nixpkgs.nixlore.dev>
In-Reply-To: <248175.rc1289250993@nixpkgs.nixlore.dev>
References: <248175@nixpkgs.nixlore.dev> <248175.rc1289250993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248175#discussion_r1289654287
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/offlineimap/default.nix b/pkgs/tools/networking/offlineimap/default.nix
> @@ -58,10 +60,13 @@ python3.pkgs.buildPythonApplication rec {
>      "offlineimap"
>    ];
>  
> +    passthru.tests.version = testers.testVersion { package = offlineimap; };

nice catch, I'm sorry. This is fixed.
