From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysz: init at 1.2.2
Date: Mon, 20 Sep 2021 19:05:02 +0000
Message-ID: <138507.rc712438194@nixpkgs.nixlore.dev>
In-Reply-To: <138507.patch.35b3dce8f593@nixpkgs.nixlore.dev>
References: <138507@nixpkgs.nixlore.dev> <138507.patch.35b3dce8f593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138507#discussion_r712438194
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sysz/default.nix b/pkgs/tools/misc/sysz/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256:0idi94jb075jki1jkm7shmicv77ylm2xjpjq6c868j9w6pvnash0";
> +  };
> +
> +  buildInputs = [ makeWrapper ];
> +  preBuild = "patchShebangs README.sh";
> +  build = "make all";

SYSZ_VERSION is up to date in the `sysz` file, i think the makefile is only meant for the developers

```suggestion

dontBuild = true;
```
