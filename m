From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolbybcsoftwaredecode: init at april-2018
Date: Thu, 10 Nov 2022 16:07:37 +0000
Message-ID: <196982.rc1019337429@nixpkgs.nixlore.dev>
In-Reply-To: <196982.patch.d5d3e334ad39@nixpkgs.nixlore.dev>
References: <196982@nixpkgs.nixlore.dev> <196982.patch.d5d3e334ad39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196982#discussion_r1019337429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dolbybcsoftwaredecode/default.nix b/pkgs/applications/audio/dolbybcsoftwaredecode/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://sourceforge/dolbybcsoftwaredecode/April-2018/SourceCode.zip";
> +    sha256 = "sha256-uLcsRIpwmJlstlGV8I4+/30+D9GDpUt7DOIP/GkXWp4=";
> +  };
> +
> +  nativeBuildInputs = [ unzip fpc ];
> +  buildPhase = ''
> +    ${fpc}/bin/fpc DolbyBi64.PP

```suggestion
    fpc DolbyBi64.PP
```
used from PATH
