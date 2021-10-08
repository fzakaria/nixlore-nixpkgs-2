From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lighthouse: initial lighthouse ethereum service
Date: Fri, 08 Oct 2021 14:12:58 +0000
Message-ID: <128984.rc725048652@nixpkgs.nixlore.dev>
In-Reply-To: <128984.patch.75a850f80a5d@nixpkgs.nixlore.dev>
References: <128984@nixpkgs.nixlore.dev> <128984.patch.75a850f80a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128984#discussion_r725048652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "An open-source Ethereum 2.0 client, written in Rust.";
> +    homepage = "https://github.com/sigp/lighthouse";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ bachp ];
> +    platforms = platforms.unix;

```suggestion
```
default for buildRustPackage
