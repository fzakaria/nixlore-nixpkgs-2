From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chia: 1.7.0 -> 2.0.1
Date: Mon, 20 Nov 2023 14:39:09 +0000
Message-ID: <252913.rc1399298784@nixpkgs.nixlore.dev>
In-Reply-To: <252913.patch.2de90cd98e34@nixpkgs.nixlore.dev>
References: <252913@nixpkgs.nixlore.dev> <252913.patch.2de90cd98e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252913#discussion_r1399298784
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bladebit/default.nix b/pkgs/applications/blockchains/bladebit/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Chia-Network/bladebit";
> +    description = "BladeBit - Fast Chia (XCH) k32-only Plotter";

```suggestion
    description = "Fast Chia (XCH) k32-only Plotter";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
