From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fluffychat updates & jsoncpp bump
Date: Tue, 28 Mar 2023 15:29:35 +0000
Message-ID: <223117.rc1150804999@nixpkgs.nixlore.dev>
In-Reply-To: <223117.rc1150612600@nixpkgs.nixlore.dev>
References: <223117@nixpkgs.nixlore.dev> <223117.rc1150612600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223117#discussion_r1150804999
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
> @@ -1,72 +1,64 @@
> [...]
> +    mkdir -p $out/bin
> +    mv * $out
>  
> -    pushd $M
> -    bash scripts/prepare.sh
> -    popd
> -  '';
> +    ln -s $out/fluffychat $out/bin/fluffychat

@SuperSandro2000 would it be better for all files to be in share?
Also, do we have a policy against things being in /?
