From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.imagededup: init at 0.3.2
Date: Tue, 18 Jul 2023 01:14:52 +0000
Message-ID: <242522.rc1266062537@nixpkgs.nixlore.dev>
In-Reply-To: <242522.patch.a1c61ad97b37@nixpkgs.nixlore.dev>
References: <242522@nixpkgs.nixlore.dev> <242522.patch.a1c61ad97b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242522#discussion_r1266062537
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imagededup/default.nix b/pkgs/development/python-modules/imagededup/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    pywavelets
> +    matplotlib
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://idealo.github.io/imagededup/";

```suggestion
    homepage = "https://idealo.github.io/imagededup/";
    changelog = "https://github.com/idealo/imagededup/releases/tag/${src.rev}";
```
Adding meta.changelog is helpful for future updates.
