From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zecwallet: init at 1.8.3
Date: Wed, 07 Sep 2022 06:43:23 +0000
Message-ID: <190039.rc964442459@nixpkgs.nixlore.dev>
In-Reply-To: <190039.patch.454a4cb1de0e@nixpkgs.nixlore.dev>
References: <190039@nixpkgs.nixlore.dev> <190039.patch.454a4cb1de0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190039#discussion_r964442459
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zecwallet/default.nix b/pkgs/applications/blockchains/zecwallet/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    '';
> +
> +  meta = with lib; {
> +    description = "A fully featured shielded wallet for Zcash with embedded zcash node";
> +    homepage = "https://www.zecwallet.co/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ethindp ];
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
