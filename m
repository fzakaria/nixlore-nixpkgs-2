From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice: 11.1.0.9615 -> 11.1.0.11664
Date: Wed, 06 Jul 2022 09:06:56 +0000
Message-ID: <178289.rc914602526@nixpkgs.nixlore.dev>
In-Reply-To: <178289.patch.6fc3f6e38145@nixpkgs.nixlore.dev>
References: <178289@nixpkgs.nixlore.dev> <178289.patch.6fc3f6e38145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178289#discussion_r914602526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
> @@ -1,156 +1,67 @@
> [...]
>      cups.lib
>    ];
>  
> -  dontPatchELF = true;
> -
> -  # wpsoffice uses `/build` in its own build system making nix things there
> -  # references to nix own build directory
> -  noAuditTmpdir = true;

```suggestion
```
