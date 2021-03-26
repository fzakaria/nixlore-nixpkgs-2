From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphia: init at 2.2
Date: Fri, 26 Mar 2021 16:24:05 +0000
Message-ID: <117606.rc602428615@nixpkgs.nixlore.dev>
In-Reply-To: <117606.patch.dcfaa98677c1@nixpkgs.nixlore.dev>
References: <117606@nixpkgs.nixlore.dev> <117606.patch.dcfaa98677c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117606#discussion_r602428615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/graphia/default.nix b/pkgs/applications/science/misc/graphia/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "graphia-app";
> +    repo = "graphia";
> +    rev = "${version}";
> +    sha256 = "sha256:05givvvg743sawqy2vhljkfgn5v1s907sflsnsv11ddx6x51na1w";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];

```suggestion
  nativeBuildInputs = [ cmake wrapQtAppsHook ];
```
