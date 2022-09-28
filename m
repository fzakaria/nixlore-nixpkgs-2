From: "ctem" <ctem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ossia-score: init at 3.1.11
Date: Wed, 28 Sep 2022 10:07:14 +0000
Message-ID: <174802.rc982210149@nixpkgs.nixlore.dev>
In-Reply-To: <174802.patch.3027e0be1b75@nixpkgs.nixlore.dev>
References: <174802@nixpkgs.nixlore.dev> <174802.patch.3027e0be1b75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174802#discussion_r982210149
X-GitHub-Login: ctem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ossia-score/default.nix b/pkgs/applications/audio/ossia-score/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    "-DSCORE_DEPLOYMENT_BUILD=1"
> +    "-DCMAKE_SKIP_RPATH=ON"
> +
> +    "-DLilv_INCLUDE_DIR=${lilv.dev}/include/lilv-0"
> +    "-DLilv_LIBRARY=${lilv}/lib/liblilv-0.so"
> +
> +    "-DSuil_INCLUDE_DIR=${suil}/include/suil-0"
> +    "-DSuil_LIBRARY=${suil}/lib/libsuil-0.so"

```suggestion
    "-DSuil_LIBRARY=${suil-qt5}/lib/libsuil-0.so"
```
