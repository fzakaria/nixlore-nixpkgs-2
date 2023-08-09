From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zitadel-tools: init at 0.4.0
Date: Wed, 09 Aug 2023 10:16:06 +0000
Message-ID: <234501.rc1288266513@nixpkgs.nixlore.dev>
In-Reply-To: <234501.patch.9d519307e3fe@nixpkgs.nixlore.dev>
References: <234501@nixpkgs.nixlore.dev> <234501.patch.9d519307e3fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234501#discussion_r1288266513
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zitadel-tools/default.nix b/pkgs/tools/misc/zitadel-tools/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  ldflags = [
> +    "-s" "-w"
> +    "-X main.version=${version}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "provides some helper tools for zitadel";

```suggestion
    description = "Helper tools for zitadel";
```
