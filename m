From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zktree:: init at 0.0.1
Date: Fri, 23 Oct 2020 14:13:25 +0000
Message-ID: <101468.rc510913164@nixpkgs.nixlore.dev>
In-Reply-To: <101468.patch.147fae2bd6cb@nixpkgs.nixlore.dev>
References: <101468@nixpkgs.nixlore.dev> <101468.patch.147fae2bd6cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101468#discussion_r510913164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zktree/default.nix b/pkgs/applications/misc/zktree/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +        sha256 = "11w86k1w5zryiq6bqr98pjhffd3l76377yz53qx0n76vc5374fk9";
> +    };
> +
> +    cargoSha256 = "1d35jrxvhf7m04s1kh0yrfhy9j9i6qzwbw2mwapgsrcsr5vhxasn";
> +
> +    meta = with lib; {
> +            description = "A small tool to display Znodes in Zookeeper in tree structure.";
> +            homepage = https://github.com/alirezameskin/zktree;

```suggestion
            homepage = "https://github.com/alirezameskin/zktree";
```
