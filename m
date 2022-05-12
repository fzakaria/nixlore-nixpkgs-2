From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] keyd: init at 2.2.5-beta and Keyd module
Date: Thu, 12 May 2022 12:51:45 +0000
Message-ID: <158793.rc871341669@nixpkgs.nixlore.dev>
In-Reply-To: <158793@nixpkgs.nixlore.dev>
References: <158793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158793#discussion_r871341669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/keyd/default.nix b/pkgs/tools/inputmethods/keyd/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "keyd";
> +    rev = "v${version}";
> +    sha256 = "sha256-YZSwXDrzly5OlNh8j+Y2/qYmGHXE5T3ZAvq7e45jVL0=";
> +  };
> +
> +  makeFlags = [ "DESTDIR=${placeholder "out"}" "PREFIX=" ];
> +
> +  buildInputs = [ python39 python39Packages.xlib ];

```suggestion
  buildInputs = [ python3 python3Packages.xlib ];
```
