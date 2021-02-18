From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcsi: 7.0.12 -> 7.0.13
Date: Thu, 18 Feb 2021 01:52:10 +0000
Message-ID: <113184.rc578070140@nixpkgs.nixlore.dev>
In-Reply-To: <113184.patch.c47a6e35de54@nixpkgs.nixlore.dev>
References: <113184@nixpkgs.nixlore.dev> <113184.patch.c47a6e35de54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113184#discussion_r578070140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/vcsi/default.nix b/pkgs/tools/video/vcsi/default.nix
> @@ -17,6 +17,9 @@ python3Packages.buildPythonApplication rec {
>      parsedatetime
>    ];
>  
> +  doCheck = false;
> +  pythonImportCheck = [ "numpy" "pillow" "jinja2" "texttable" "parsedatetime" ];

```suggestion
  pythonImportCheck = [ "vcsi" ];
```
