From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fluffychat updates & jsoncpp bump
Date: Thu, 30 Mar 2023 21:50:30 +0000
Message-ID: <223117.rc1153821432@nixpkgs.nixlore.dev>
In-Reply-To: <223117.rc1150612600@nixpkgs.nixlore.dev>
References: <223117@nixpkgs.nixlore.dev> <223117.rc1150612600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223117#discussion_r1153821432
X-GitHub-Login: SuperSandro2000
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

> would it be better for all files to be in share?

That would be an option.

> Also, do we have a policy against things being in /?

Didn't looked through the docs if there is but it is not that nice and if we easily can fix it, we should do it.
