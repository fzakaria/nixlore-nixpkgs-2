From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcdr: init at 1.1.1
Date: Mon, 11 Sep 2023 22:49:04 +0000
Message-ID: <254630.rc1322149107@nixpkgs.nixlore.dev>
In-Reply-To: <254630.patch.7844807c9a68@nixpkgs.nixlore.dev>
References: <254630@nixpkgs.nixlore.dev> <254630.patch.7844807c9a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254630#discussion_r1322149107
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fastcdr/default.nix b/pkgs/development/libraries/fastcdr/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  outputs = [ "out" ] ++ lib.optional withDocs "doc";
> +
> +  nativeBuildInputs = [ cmake ]
> +  ++ lib.optionals withDocs [
> +    doxygen
> +    graphviz-nox
> +  ];

```suggestion
  nativeBuildInputs = [ 
    cmake 
  ] ++ lib.optionals withDocs [
    doxygen
    graphviz-nox
  ];
```
