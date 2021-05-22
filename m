From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: octave_kernel at 0.32.0, metakernel at 0.27.5
Date: Sat, 22 May 2021 14:16:50 +0000
Message-ID: <123948.rc637409364@nixpkgs.nixlore.dev>
In-Reply-To: <123948.patch.30013a617464@nixpkgs.nixlore.dev>
References: <123948@nixpkgs.nixlore.dev> <123948.patch.30013a617464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123948#discussion_r637409364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/octave/kernel.nix b/pkgs/applications/editors/jupyter-kernels/octave/kernel.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.32.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0dfbxfcf3bz4jswnpkibnjwlkgy0y4j563nrhaqxv3nfa65bksif";
> +  };
> +
> +  buildInputs = [ metakernel ipykernel ];

```suggestion
  propagatedBuildInputs = [ metakernel ipykernel ];
```
