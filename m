From: "iquerejeta" <iquerejeta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blst: init at 0.3.10
Date: Fri, 30 Jun 2023 06:21:48 +0000
Message-ID: <220486.rc1247481198@nixpkgs.nixlore.dev>
In-Reply-To: <220486.rc1246746293@nixpkgs.nixlore.dev>
References: <220486@nixpkgs.nixlore.dev> <220486.rc1246746293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220486#discussion_r1247481198
X-GitHub-Login: iquerejeta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blst/default.nix b/pkgs/development/libraries/blst/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +    mkdir -p $out/lib
> +    cp ./libblst.a $out/lib/
> +
> +    runHook postInstall
> +  '';
> +
> +  enableParallelBuilding = true;

Should I just remove this line then?
