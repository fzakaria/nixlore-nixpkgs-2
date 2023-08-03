From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmserve: init at 1.0.0
Date: Thu, 03 Aug 2023 21:38:13 +0000
Message-ID: <228659.rc1283745491@nixpkgs.nixlore.dev>
In-Reply-To: <228659.patch.7079aa85667b@nixpkgs.nixlore.dev>
References: <228659@nixpkgs.nixlore.dev> <228659.patch.7079aa85667b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228659#discussion_r1283745491
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wasmserve/default.nix b/pkgs/development/tools/wasmserve/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  vendorHash = null;
> +
> +  meta = with lib; {
> +    description = "An HTTP server for testing Wasm";
> +    homepage = "https://github.com/hajimehoshi/wasmserve";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.kirillrdy ];

```suggestion
    maintainers = with maintainers; [ kirillrdy ];
```
