From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflare-warp: init
Date: Fri, 16 Sep 2022 16:34:20 +0000
Message-ID: <168092.rc973202551@nixpkgs.nixlore.dev>
In-Reply-To: <168092.rc973019678@nixpkgs.nixlore.dev>
References: <168092@nixpkgs.nixlore.dev> <168092.rc973019678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168092#discussion_r973202551
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cloudflare-warp/default.nix b/pkgs/tools/networking/cloudflare-warp/default.nix
> @@ -1,24 +1,30 @@
> [...]
>  
>    nativeBuildInputs = [
>      dpkg
>      autoPatchelfHook
> +    makeWrapper
>    ];
>  
>    buildInputs = [ dbus ];

Why `${pname}`? Wouldn't this call `cloudflare-warp` instead of `warp-cli`?. To be honest, I haven't used the teams enrollment feature as shown on the exec.
