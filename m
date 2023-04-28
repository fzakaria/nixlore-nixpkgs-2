From: "LuisChDev" <LuisChDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nordvpn: init at 3.15.5
Date: Fri, 28 Apr 2023 05:47:03 +0000
Message-ID: <220616.rc1179952390@nixpkgs.nixlore.dev>
In-Reply-To: <220616.rc1176620456@nixpkgs.nixlore.dev>
References: <220616@nixpkgs.nixlore.dev> <220616.rc1176620456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220616#discussion_r1179952390
X-GitHub-Login: LuisChDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nordvpn/default.nix b/pkgs/applications/networking/nordvpn/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    nativeBuildInputs = [ dpkg autoPatchelfHook stdenv.cc.cc.lib ];
> +
> +    dontConfigure = true;
> +    dontBuild = true;
> +
> +    unpackPhase = ''
> +      runHook preUnpack
> +      dpkg --fsys-tarfile $src | tar --extract

done
