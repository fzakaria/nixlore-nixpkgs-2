From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmserve: init at 1.0.0
Date: Sat, 29 Apr 2023 10:17:32 +0000
Message-ID: <228659.rc1181036475@nixpkgs.nixlore.dev>
In-Reply-To: <228659.r1406926664@nixpkgs.nixlore.dev>
References: <228659@nixpkgs.nixlore.dev> <228659.r1406926664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228659#discussion_r1181036475
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/wasmserve/default.nix b/pkgs/servers/wasmserve/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +  vendorHash = null;
> +  meta = with lib; {
> +    description = "An HTTP server for testing Wasm";
> +    homepage = "https://github.com/hajimehoshi/wasmserve";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.kirillrdy ];
> +    platforms = platforms.all;

This should have been set by buildGoModule by default.
