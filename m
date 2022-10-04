From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts-emoji: 2.034 -> 2.038 [Unicode 15.0]
Date: Tue, 04 Oct 2022 00:10:37 +0000
Message-ID: <194105.rc986330552@nixpkgs.nixlore.dev>
In-Reply-To: <194105.rc986321005@nixpkgs.nixlore.dev>
References: <194105@nixpkgs.nixlore.dev> <194105.rc986321005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194105#discussion_r986330552
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -171,8 +171,10 @@ in
>      enableParallelBuilding = true;
>  
>      installPhase = ''
> +      runHook preInstall
>        mkdir -p $out/share/fonts/noto
> -      cp NotoColorEmoji.ttf fonts/NotoEmoji-Regular.ttf $out/share/fonts/noto

Good to know! Would be nice to be able to build that from source then, as well.
