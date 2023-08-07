From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Mon, 07 Aug 2023 08:22:30 +0000
Message-ID: <245670.rc1285541715@nixpkgs.nixlore.dev>
In-Reply-To: <245670.patch.ba9b639ddd50@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.patch.ba9b639ddd50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1285541715
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nbqa/default.nix b/pkgs/tools/misc/nbqa/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    owner = "nbQA-dev";
> +    repo = "nbQA";
> +    rev = version;
> +    hash = "sha256-CTF5HisBS44Ta18cVT04UrMIF30WmEBwZBGW7fkKXwk=";
> +  };
> +
> +  passthru.optional-dependencies = {
> +    # Based on https://github.com/nbQA-dev/nbQA/blob/1.7.0/setup.cfg#L47-L56

```suggestion
```
This is not a meaningful comment because it is obvious.
