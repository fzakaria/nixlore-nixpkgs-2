From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsdd: 0.7.0 -> 0.7.1
Date: Mon, 19 Dec 2022 14:20:58 +0000
Message-ID: <206843.rc1052252478@nixpkgs.nixlore.dev>
In-Reply-To: <206843.patch.376345c705ab@nixpkgs.nixlore.dev>
References: <206843@nixpkgs.nixlore.dev> <206843.patch.376345c705ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206843#discussion_r1052252478
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/wsdd/default.nix b/pkgs/servers/wsdd/default.nix
> @@ -19,10 +21,15 @@ stdenv.mkDerivation rec {
>      # Increase timeout to socket urlopen
>      # See https://github.com/christgau/wsdd/issues/80#issuecomment-76848906
>      ./increase_timeout.patch
> +    # Implicitly use currently running asyncio loop
> +    # The patch is based on this commit:
> +    # https://github.com/christgau/wsdd/commit/0aef2d73c01162d746414c25f1556ae510289cf4
> +    ./implicitly_yuse_currently_running_asyncio_loop.patch

Typo in filename, the actual patch file name would also need to be changed.
```suggestion
    ./implicitly_use_currently_running_asyncio_loop.patch
```
