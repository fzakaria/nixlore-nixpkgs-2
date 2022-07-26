From: "shikanime" <shikanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc: init at 2.4.1
Date: Tue, 26 Jul 2022 20:04:53 +0000
Message-ID: <173681.rc930365129@nixpkgs.nixlore.dev>
In-Reply-To: <173681.rc923184935@nixpkgs.nixlore.dev>
References: <173681@nixpkgs.nixlore.dev> <173681.rc923184935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173681#discussion_r930365129
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make
> +    runHook postBuild
> +  '';
> +

I just did it with a TODO, I will try to look into it in the near future, thanks for taking your time for me.
