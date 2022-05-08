From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rofi-rbw : init at 0.5.0
Date: Sun, 08 May 2022 20:02:17 +0000
Message-ID: <171160.rc867535875@nixpkgs.nixlore.dev>
In-Reply-To: <171160.patch.a51d7fe682d5@nixpkgs.nixlore.dev>
References: <171160@nixpkgs.nixlore.dev> <171160.patch.a51d7fe682d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171160#discussion_r867535875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-rbw/default.nix b/pkgs/applications/misc/rofi-rbw/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "rofi-rbw";
> +    rev = version;
> +    hash = "sha256-1RDwb8lKls6+X/XtARbi4F7sK4nT03Iy3Wb9N1LEa5o=";
> +  };
> +
> +  propagatedBuildInputs = [ configargparse ];
> +  
> +  pythonImportsCheck = [ "rofi_rbw" ];

```suggestion

  pythonImportsCheck = [ "rofi_rbw" ];
```
