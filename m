From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wasmedge: init at 0.10.1
Date: Tue, 02 Aug 2022 13:15:14 +0000
Message-ID: <184801.rc935580832@nixpkgs.nixlore.dev>
In-Reply-To: <184801.patch.05c3fc6793df@nixpkgs.nixlore.dev>
References: <184801@nixpkgs.nixlore.dev> <184801.patch.05c3fc6793df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184801#discussion_r935580832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wasmedge/default.nix b/pkgs/development/tools/wasmedge/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "-DWASMEDGE_BUILD_AOT_RUNTIME=OFF" # Fails otherwise
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://wasmedge.org/";
> +    license = with licenses; [asl20];
> +    description = "A lightweight, high-performance, and extensible WebAssembly runtime for cloud native, edge, and decentralized applications";
> +    maintainers = with maintainers; [dit7ya];

```suggestion
    description = "A lightweight, high-performance, and extensible WebAssembly runtime for cloud native, edge, and decentralized applications";
    homepage = "https://wasmedge.org/";
    license = with licenses; [ asl20 ];
    maintainers = with maintainers; [ dit7ya ];
```
