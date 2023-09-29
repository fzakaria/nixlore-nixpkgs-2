From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gbar: init at unstable-2023-09-21
Date: Fri, 29 Sep 2023 22:11:55 +0000
Message-ID: <257557.rc1341829055@nixpkgs.nixlore.dev>
In-Reply-To: <257557.patch.131661dee419@nixpkgs.nixlore.dev>
References: <257557@nixpkgs.nixlore.dev> <257557.patch.131661dee419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257557#discussion_r1341829055
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gb/gbar/package.nix b/pkgs/by-name/gb/gbar/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    meson
> +    ninja
> +  ];

```suggestion
  nativeBuildInputs = [
    meson
    ninja
    cmake
    pkg-config
  ];
```
