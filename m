From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wamr: init at 1.2.2
Date: Mon, 22 May 2023 17:24:16 +0000
Message-ID: <230388.rc1200812142@nixpkgs.nixlore.dev>
In-Reply-To: <230388.rc1200780811@nixpkgs.nixlore.dev>
References: <230388@nixpkgs.nixlore.dev> <230388.rc1200780811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230388#discussion_r1200812142
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wamr/default.nix b/pkgs/development/interpreters/wamr/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "WebAssembly Micro Runtime";
> +    homepage = "https://github.com/bytecodealliance/wasm-micro-runtime";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ereslibre ];
> +    platforms = platforms.linux;

Thanks a lot for your reviews @alyssais; very appreciated. I updated the derivation.
