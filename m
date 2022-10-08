From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflare-warp: init
Date: Sat, 08 Oct 2022 18:22:56 +0000
Message-ID: <168092.rc990672821@nixpkgs.nixlore.dev>
In-Reply-To: <168092.rc973019678@nixpkgs.nixlore.dev>
References: <168092@nixpkgs.nixlore.dev> <168092.rc973019678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168092#discussion_r990672821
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

@liff so, the package has been updated recently and it didn't include these changes. This PR will only include the module update, so I might do (or if you want, feel free to do it) this change on another PR.
