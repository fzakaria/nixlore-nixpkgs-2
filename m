From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.deemix: init at 3.4.1
Date: Tue, 03 Aug 2021 20:02:12 +0000
Message-ID: <132580.rc682062700@nixpkgs.nixlore.dev>
In-Reply-To: <132580.patch.09f0d12e73d4@nixpkgs.nixlore.dev>
References: <132580@nixpkgs.nixlore.dev> <132580.patch.09f0d12e73d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132580#discussion_r682062700
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deemix/default.nix b/pkgs/development/python-modules/deemix/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    deezer-py
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://git.freezer.life/RemixDev/deemix-py";
> +    description = "deemix is a deezer downloader built from the ashes of Deezloader Remix.";

```suggestion
    description = "Deezer downloader built from the ashes of Deezloader Remix";
```

see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
