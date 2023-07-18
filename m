From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 00:20:58 +0000
Message-ID: <240498.rc1266039950@nixpkgs.nixlore.dev>
In-Reply-To: <240498.r1533850679@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.r1533850679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1266039950
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py b/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py
> @@ -0,0 +1,311 @@
> [...]
> +class ReleaseFeatures(BaseModel):
> +    root_dirs: Sequence[str] = Field(alias="rootDirs")
> +    has_bin: bool = Field(False, alias="hasBin")
> +    has_dev: bool = Field(False, alias="hasDev")
> +    has_doc: bool = Field(False, alias="hasDoc")
> +    has_lib: bool = Field(False, alias="hasLib")
> +    has_static: bool = Field(False, alias="hasStatic")
> +    has_sample: bool = Field(False, alias="hasSample")

why are `alias`es necessary?
