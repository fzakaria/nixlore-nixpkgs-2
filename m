From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_kernel: init at 1.6.0
Date: Fri, 24 Jun 2022 14:21:09 +0000
Message-ID: <171202.rc906114310@nixpkgs.nixlore.dev>
In-Reply-To: <171202.patch.edb7e6721678@nixpkgs.nixlore.dev>
References: <171202@nixpkgs.nixlore.dev> <171202.patch.edb7e6721678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171202#discussion_r906114310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/coq/kernel.nix b/pkgs/applications/editors/jupyter-kernels/coq/kernel.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "EugeneLoy";
> +    repo = "coq_jupyter";
> +    rev = "v${version}";
> +    sha256 = "sha256-+Pp51cxeqjg5MW4CEccNWVjNcY9iyFNATIEage9RWJ0=";
> +  };
> +
> +  propagatedBuildInputs = (with python3.pkgs; [ipykernel future]) ++ [coq];

```suggestion
  propagatedBuildInputs = (with python3.pkgs; [ ipykernel future ]) ++ [ coq ];
```
