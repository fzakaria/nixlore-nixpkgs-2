From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deadbeef 1.8.4 -> 1.9.1
Date: Wed, 29 Jun 2022 15:31:31 +0000
Message-ID: <173484.rc910115944@nixpkgs.nixlore.dev>
In-Reply-To: <173484.patch.dd52d4036719@nixpkgs.nixlore.dev>
References: <173484@nixpkgs.nixlore.dev> <173484.patch.dd52d4036719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173484#discussion_r910115944
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/plugins/playlist-manager.nix b/pkgs/applications/audio/deadbeef/plugins/playlist-manager.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +    mkdir -p $out/lib/deadbeef/
> +    cp *.so $out/lib/deadbeef/
> +
> +    runHook postInstall
> +  '';
> +
> +  buildFlags = [ "CFLAGS=-I${deadbeef}/include/deadbeef" "gtk3" ];

Same `git blame`-ability argument applies to `buildFlags`.
