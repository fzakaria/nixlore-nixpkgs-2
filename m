From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-anthy: init at 5.0.13
Date: Tue, 10 Jan 2023 19:47:58 +0000
Message-ID: <209638.rc1066247591@nixpkgs.nixlore.dev>
In-Reply-To: <209638.patch.2e7c15c76fbd@nixpkgs.nixlore.dev>
References: <209638@nixpkgs.nixlore.dev> <209638.patch.2e7c15c76fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209638#discussion_r1066247591
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix
> @@ -0,0 +1,27 @@
> [...]
> +    url = "https://download.fcitx-im.org/fcitx5/fcitx5-anthy/${pname}-${version}.tar.xz";
> +    sha256 = "EGpyYiNalm4En3Oa++hyOSPLhjbkVcDyZt3LqamfSOI=";
> +  };
> +
> +  nativeBuildInputs = [ cmake extra-cmake-modules pkg-config ];
> +  buildInputs = [ fcitx5 anthy gettext ];
> +
> +  preinstall = ''

```suggestion
  preInstall = ''
```

This should be `preInstall`, with a capital `i`
