From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deadbeef 1.8.4 -> 1.9.1
Date: Wed, 29 Jun 2022 11:38:10 +0000
Message-ID: <173484.rc909522983@nixpkgs.nixlore.dev>
In-Reply-To: <173484.rc909508719@nixpkgs.nixlore.dev>
References: <173484@nixpkgs.nixlore.dev> <173484.rc909508719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173484#discussion_r909522983
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/plugins/playlist-manager.nix b/pkgs/applications/audio/deadbeef/plugins/playlist-manager.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  buildFlags = [ "CFLAGS=-I${deadbeef}/include/deadbeef" "gtk3" ];
> +
> +  meta = with lib; {
> +    description = "Removes duplicate and vanished files from the current playlist";
> +    homepage = "https://github.com/kpcee/deadbeef-playlist-manager";
> +    license = licenses.gpl2;

frankly I don't know which specific GPL version this is supposed to correspond to since no specific version is mentioned: https://github.com/kpcee/deadbeef-playlist-manager/blob/b1393022b2d9ea0a19b845420146e0fc56cd9c0a/main.c#L4 , GPL2 is a guess :/
