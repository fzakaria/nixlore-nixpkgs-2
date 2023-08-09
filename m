From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Offlineimap passthru.tests.version and meta.mainProgram
Date: Wed, 09 Aug 2023 22:01:56 +0000
Message-ID: <248175.rc1289250993@nixpkgs.nixlore.dev>
In-Reply-To: <248175.patch.b9bbe58d176b@nixpkgs.nixlore.dev>
References: <248175@nixpkgs.nixlore.dev> <248175.patch.b9bbe58d176b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248175#discussion_r1289250993
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/offlineimap/default.nix b/pkgs/tools/networking/offlineimap/default.nix
> @@ -58,10 +60,13 @@ python3.pkgs.buildPythonApplication rec {
>      "offlineimap"
>    ];
>  
> +    passthru.tests.version = testers.testVersion { package = offlineimap; };

```suggestion
  passthru.tests.version = testers.testVersion { package = offlineimap; };
```
