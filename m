From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firestarter: 1.7.4 -> 2.0
Date: Fri, 20 Aug 2021 19:48:39 +0000
Message-ID: <134992.rc693183135@nixpkgs.nixlore.dev>
In-Reply-To: <134992.patch.4958c8e98b71@nixpkgs.nixlore.dev>
References: <134992@nixpkgs.nixlore.dev> <134992.patch.4958c8e98b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134992#discussion_r693183135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/firestarter/default.nix b/pkgs/applications/misc/firestarter/default.nix
> @@ -1,32 +1,85 @@
> [...]
> +    "-DFIRESTARTER_BUILD_HWLOC=OFF"
> +    "-DCMAKE_C_COMPILER_WORKS=1"
> +    "-DCMAKE_CXX_COMPILER_WORKS=1"
> +  ] ++ lib.optionals withCuda [
> +    "-DFIRESTARTER_BUILD_TYPE=FIRESTARTER_CUDA"
> +  ];
> +
> +  enableParalellBuilding = true;

```suggestion
```

set by cmake automatically.
