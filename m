From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kssd: 1.1 -> 2.21; enable aarch64-linux support
Date: Wed, 01 Nov 2023 09:58:46 +0000
Message-ID: <243431.rc1378599675@nixpkgs.nixlore.dev>
In-Reply-To: <243431.patch.10c3a4062187@nixpkgs.nixlore.dev>
References: <243431@nixpkgs.nixlore.dev> <243431.patch.10c3a4062187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243431#discussion_r1378599675
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kssd/default.nix b/pkgs/applications/science/biology/kssd/default.nix
> @@ -1,38 +1,46 @@
> [...]
> +
>    meta = with lib; {
>      description = "K-mer substring space decomposition";
>      license     = licenses.asl20;
>      homepage    = "https://github.com/yhg926/public_kssd";
>      maintainers = with maintainers; [ unode ];
> -    platforms = [ "x86_64-linux" ];
> +    platforms = platforms.linux;

@natsukium can you please set `meta.mainProgram`
