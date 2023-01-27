From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantlib: init at 1.29
Date: Fri, 27 Jan 2023 02:18:58 +0000
Message-ID: <212755.rc1088530751@nixpkgs.nixlore.dev>
In-Reply-To: <212755.patch.5696ea6444bd@nixpkgs.nixlore.dev>
References: <212755@nixpkgs.nixlore.dev> <212755.patch.5696ea6444bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212755#discussion_r1088530751
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quantlib/default.nix b/pkgs/development/libraries/quantlib/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "QuantLib-v${version}";
> +    sha256 = "sha256-TpVn3zPru/GtdNqDH45YdOkm7fkJzv/qay9SY3J6Jiw=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ boost ];
> +
> +  passthru.updateScript = gitUpdater { };

Unneeded because automatic.
```suggestion
```
