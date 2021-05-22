From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: octave_kernel at 0.32.0, metakernel at 0.27.5
Date: Sat, 22 May 2021 06:09:56 +0000
Message-ID: <123948.rc637361230@nixpkgs.nixlore.dev>
In-Reply-To: <123948.patch.d026185c79ee@nixpkgs.nixlore.dev>
References: <123948@nixpkgs.nixlore.dev> <123948.patch.d026185c79ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123948#discussion_r637361230
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metakernel/default.nix b/pkgs/development/python-modules/metakernel/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  propagatedBuildInputs = [ipykernel];
> +
> +  # Tests hang, so disable
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Jupyter/IPython Kernel Tools";
> +    homepage = https://github.com/Calysto/metakernel;

```suggestion
    homepage = "https://github.com/Calysto/metakernel";
```
rfc 45
