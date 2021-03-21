From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] play-with-mpv: init at 2020-05-18
Date: Sun, 21 Mar 2021 02:52:45 +0000
Message-ID: <93473.rc598211384@nixpkgs.nixlore.dev>
In-Reply-To: <93473.patch.dadad73c0b49@nixpkgs.nixlore.dev>
References: <93473@nixpkgs.nixlore.dev> <93473.patch.dadad73c0b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93473#discussion_r598211384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/play-with-mpv/default.nix b/pkgs/tools/video/play-with-mpv/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    url = "https://github.com/thann/install_freedesktop/tarball/2673e8da4a67bee0ffc52a0ea381a541b4becdd4";
> +    sha256 = "0j8d5jdcyqbl5p6sc1ags86v3hr2sghmqqi99d1mvc064g90ckrv";
> +  };
> +
> +  nativeBuildInputs = [ git ];
> +  propagatedBuildInputs = [ youtube-dl ];
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
