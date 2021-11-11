From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warcio: init at 1.7.4
Date: Thu, 11 Nov 2021 17:03:22 +0000
Message-ID: <139766.rc747672065@nixpkgs.nixlore.dev>
In-Reply-To: <139766.patch.ddab64189776@nixpkgs.nixlore.dev>
References: <139766@nixpkgs.nixlore.dev> <139766.patch.ddab64189776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139766#discussion_r747672065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warcio/default.nix b/pkgs/development/python-modules/warcio/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +      url = "https://github.com/webrecorder/warcio/pull/135/commits/2546fe457c57ab0b391764a4ce419656458d9d07.patch";
> +      sha256 = "sha256-3izm9LvAeOFixiIUUqmd5flZIxH92+NxL7jeu35aObQ=";
> +    })
> +  ];
> +
> +  propagatedBuildInputs = [
> +    six
> +    setuptools # needs pkg_resources at runtime to get the version

```suggestion
    setuptools
```
