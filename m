From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qtile: enable wayland backend
Date: Wed, 20 Oct 2021 11:16:16 +0000
Message-ID: <141866.rc732669049@nixpkgs.nixlore.dev>
In-Reply-To: <141866.patch.c00092afde5f@nixpkgs.nixlore.dev>
References: <141866@nixpkgs.nixlore.dev> <141866.patch.c00092afde5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141866#discussion_r732669049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywayland/default.nix b/pkgs/development/python-modules/pywayland/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0IMNOPTmY22JCHccIVuZxDhVr41cDcKNkx8bp+5h2CU=";
> +  };
> +
> +  checkInputs = [ pytestCheckHook ];
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ wayland ];
> +  propagatedBuildInputs = [ cffi ];

```suggestion
  nativeBuildInputs = [ pkg-config ];

  buildInputs = [ wayland ];

  propagatedBuildInputs = [ cffi ];

  checkInputs = [ pytestCheckHook ];
```
