From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Thu, 15 Dec 2022 01:03:36 +0000
Message-ID: <178258.rc1049115593@nixpkgs.nixlore.dev>
In-Reply-To: <178258.patch.d0745d7b3b17@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev> <178258.patch.d0745d7b3b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#discussion_r1049115593
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poac/default.nix b/pkgs/development/tools/poac/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-jXYPeI/rVuTr7OYV5sMgNr+U1OfN0XZtun6mihtlErY=";
> +  };
> +
> +  preConfigure = ''
> +    mkdir -p ${placeholder "out"}/share/cpm
> +    cp ${cpm}/share/cpm/CPM.cmake ${placeholder "out"}/share/cpm/CPM_0.35.1.cmake

```suggestion
    cp ${cpm-cmake}/share/cpm/CPM.cmake ${placeholder "out"}/share/cpm/CPM_0.35.1.cmake
```
