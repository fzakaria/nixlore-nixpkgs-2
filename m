From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qv2ray: Init at 2.6.3
Date: Mon, 01 Jun 2020 18:10:24 +0000
Message-ID: <89322.rc433402243@nixpkgs.nixlore.dev>
In-Reply-To: <89322.patch.7489594a0707@nixpkgs.nixlore.dev>
References: <89322@nixpkgs.nixlore.dev> <89322.patch.7489594a0707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89322#discussion_r433402243
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/qv2ray/default.nix b/pkgs/applications/networking/qv2ray/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  preConfigure = ''
> +    export _QV2RAY_BUILD_INFO_="Qv2ray Nixpkgs"
> +    export _QV2RAY_BUILD_EXTRA_INFO_="(Nixpkgs build) $(uname -a | cut -d " " -f3,13)"
> +  '';
> +
> +  installPhase = ''
> +    cmake --install .
> +  '';

are you sure this is not the default?
