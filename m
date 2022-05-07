From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rofi-rbw : init at 0.5.0
Date: Sat, 07 May 2022 13:31:15 +0000
Message-ID: <171160.rc867352645@nixpkgs.nixlore.dev>
In-Reply-To: <171160.patch.a51d7fe682d5@nixpkgs.nixlore.dev>
References: <171160@nixpkgs.nixlore.dev> <171160.patch.a51d7fe682d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171160#discussion_r867352645
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-rbw/default.nix b/pkgs/applications/misc/rofi-rbw/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "fdw";
> +    repo = "rofi-rbw";
> +    rev = version;
> +    hash = "sha256-1RDwb8lKls6+X/XtARbi4F7sK4nT03Iy3Wb9N1LEa5o=";
> +  };
> +
> +  pythonImportsCheck = [ "rofi_rbw" ];
> +  propagatedBuildInputs = [ configargparse ];

```suggestion
  propagatedBuildInputs = [ configargparse ];
  
  pythonImportsCheck = [ "rofi_rbw" ];  
```
To keep some kind of cleanliness into the code, the build process specs should go first, and the checks should go last.
