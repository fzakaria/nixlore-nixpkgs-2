From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pridecat: init at unstable-2020-06-19
Date: Wed, 23 Feb 2022 13:37:59 +0000
Message-ID: <161140.rc812898462@nixpkgs.nixlore.dev>
In-Reply-To: <161140.patch.3e3d28cc36e3@nixpkgs.nixlore.dev>
References: <161140@nixpkgs.nixlore.dev> <161140.patch.3e3d28cc36e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161140#discussion_r812898462
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pridecat/default.nix b/pkgs/tools/misc/pridecat/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "unstable-2020-06-19";
> +  src = fetchFromGitHub {
> +    owner = "lunasorcery";
> +    repo = "pridecat";
> +    rev = "92396b11459e7a4b5e8ff511e99d18d7a1589c96";
> +    sha256 = "sha256-PyGLbbsh9lFXhzB1Xn8VQ9zilivycGFEIc7i8KXOxj8=";
> +  };
> +  patches = [ ./fix_install.patch ];

```suggestion
  version = "unstable-2020-06-19";

  src = fetchFromGitHub {
    owner = "lunasorcery";
    repo = "pridecat";
    rev = "92396b11459e7a4b5e8ff511e99d18d7a1589c96";
    sha256 = "sha256-PyGLbbsh9lFXhzB1Xn8VQ9zilivycGFEIc7i8KXOxj8=";
  };

  patches = [ ./fix_install.patch ];
```
