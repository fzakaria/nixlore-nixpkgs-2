From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netease-cloud-music-gtk: 1.2.2 -> 2.0.1
Date: Sun, 07 Aug 2022 13:23:47 +0000
Message-ID: <185504.rc939667584@nixpkgs.nixlore.dev>
In-Reply-To: <185504.rc939667488@nixpkgs.nixlore.dev>
References: <185504@nixpkgs.nixlore.dev> <185504.rc939667488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185504#discussion_r939667584
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/netease-cloud-music-gtk/default.nix b/pkgs/applications/audio/netease-cloud-music-gtk/default.nix
> @@ -1,43 +1,60 @@
> [...]
> -    repo = "netease-cloud-music-gtk";
> +    repo = pname;
>      rev = version;
> -    sha256 = "sha256-42MaylfG5LY+TiYHWQMoh9CiVLShKXSBpMrxdWhujow=";
> +    hash = "sha256-dlJZvmfw9+cavAysxVzCekgPdygg5zbU3ZR5BOjPk08=";
> +  };
> +
> +  patches = [ ./cargo-lock.patch ];

Upstream refused to do so: https://github.com/gmg137/netease-cloud-music-gtk/issues/118
