From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemdgenie: init at 0.99.0
Date: Sun, 31 Oct 2021 13:18:25 +0000
Message-ID: <143984.rc739810089@nixpkgs.nixlore.dev>
In-Reply-To: <143984.patch.5879cfa6a7cd@nixpkgs.nixlore.dev>
References: <143984@nixpkgs.nixlore.dev> <143984.patch.5879cfa6a7cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143984#discussion_r739810089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/systemdgenie/default.nix b/pkgs/applications/system/systemdgenie/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = pname;
> +    owner = "system";
> +    rev = "v${version}";
> +    hash = "sha256-y+A2OuK1ZooPY5W0SsXEb1aaOAJ2b7QSwiumolmAaR4=";
> +  };
> +  nativeBuildInputs = [ cmake extra-cmake-modules wrapQtAppsHook ];
> +  buildInputs = [ kxmlgui kdelibs4support ];
> +  meta = with lib; {

```suggestion
    sha256 = "sha256-y+A2OuK1ZooPY5W0SsXEb1aaOAJ2b7QSwiumolmAaR4=";
  };

  nativeBuildInputs = [ cmake extra-cmake-modules wrapQtAppsHook ];

  buildInputs = [ kxmlgui kdelibs4support ];

  meta = with lib; {
```
