From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qtile: enable wayland backend
Date: Wed, 20 Oct 2021 11:16:52 +0000
Message-ID: <141866.rc732669488@nixpkgs.nixlore.dev>
In-Reply-To: <141866.patch.6128cbe13641@nixpkgs.nixlore.dev>
References: <141866@nixpkgs.nixlore.dev> <141866.patch.6128cbe13641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141866#discussion_r732669488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywlroots/default.nix b/pkgs/development/python-modules/pywlroots/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    inherit pname version;
> +    sha256 = "jzHh5ubonn6pCaOp+Dnr7tA9n5DdZ28hBM+03jZZlvc=";
> +  };
> +
> +  checkInputs = [ pytestCheckHook ];
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libinput libxkbcommon pixman udev wayland wlroots ];
> +  propagatedBuildInputs = [ cffi pywayland xkbcommon ];

```suggestion
  nativeBuildInputs = [ pkg-config ];

  buildInputs = [ libinput libxkbcommon pixman udev wayland wlroots ];

  propagatedBuildInputs = [ cffi pywayland xkbcommon ];

  checkInputs = [ pytestCheckHook ];
```
