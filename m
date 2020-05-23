From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-go: fix executable name
Date: Sat, 23 May 2020 14:44:52 +0000
Message-ID: <88610.rc429552047@nixpkgs.nixlore.dev>
In-Reply-To: <88610.rc429522737@nixpkgs.nixlore.dev>
References: <88610@nixpkgs.nixlore.dev> <88610.rc429522737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88610#discussion_r429552047
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-go/default.nix b/pkgs/tools/networking/wireguard-go/default.nix
> @@ -17,6 +17,10 @@ buildGoPackage rec {
>  
>    passthru.updateScript = ./update.sh;
>  
> +  postInstall = ''
> +    ln -sf $out/bin/wireguard $out/bin/wireguard-go

@Mic92 @flokli fixed.
