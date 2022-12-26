From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: 5.1 -> 5.2, readline: 8.1 -> 8.2
Date: Mon, 26 Dec 2022 02:17:51 +0000
Message-ID: <207083.rc1057030906@nixpkgs.nixlore.dev>
In-Reply-To: <207083@nixpkgs.nixlore.dev>
References: <207083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207083#discussion_r1057030906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.2.nix b/pkgs/shells/bash/5.2.nix
> @@ -55,7 +56,7 @@ stdenv.mkDerivation rec {
>    patchFlags = [ "-p0" ];
>  
>    patches = upstreamPatches
> -    ++ [ ./pgrp-pipe-5.1.patch ];
> +    ++ [ ./pgrp-pipe-5.2.patch ];

```suggestion
    ++ [ ./pgrp-pipe-5.patch ];
```
