From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: hardcode ppdc path to fix #44230 and add -n to gzip to improve reproducibility
Date: Mon, 05 Jul 2021 21:10:06 +0000
Message-ID: <128812.rc664127449@nixpkgs.nixlore.dev>
In-Reply-To: <128812.patch.1422563f5468@nixpkgs.nixlore.dev>
References: <128812@nixpkgs.nixlore.dev> <128812.patch.1422563f5468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128812#discussion_r664127449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
> @@ -102,6 +102,11 @@ python3Packages.buildPythonApplication {
>    ];
>  
>    prePatch = ''

```suggestion
  postPatch = ''
```
