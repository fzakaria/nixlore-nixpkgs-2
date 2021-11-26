From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "Lightweight Music Server" application + service
Date: Fri, 26 Nov 2021 00:58:28 +0000
Message-ID: <147408.rc757172872@nixpkgs.nixlore.dev>
In-Reply-To: <147408.patch.be6076c8bcee@nixpkgs.nixlore.dev>
References: <147408@nixpkgs.nixlore.dev> <147408.patch.be6076c8bcee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147408#discussion_r757172872
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/lms/default.nix b/pkgs/servers/misc/lms/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0rkky9c1yiqlgs9amrcnqsxdcwc7s7qghc1s1m0mbannsr1rb8rn";
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ cmake pkgconfig gtest ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config gtest ];
```
