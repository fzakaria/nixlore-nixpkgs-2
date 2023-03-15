From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-v2ray-plugin: no auto update
Date: Wed, 15 Mar 2023 07:51:35 +0000
Message-ID: <221276.rc1136653470@nixpkgs.nixlore.dev>
In-Reply-To: <221276.rc1136636021@nixpkgs.nixlore.dev>
References: <221276@nixpkgs.nixlore.dev> <221276.rc1136636021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221276#discussion_r1136653470
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/shadowsocks-v2ray-plugin/default.nix b/pkgs/tools/networking/shadowsocks-v2ray-plugin/default.nix
> @@ -3,6 +3,7 @@
>  buildGoModule rec {
>    pname = "shadowsocks-v2ray-plugin";
>    version = "1.3.1";
> +  # nixpkgs-update: no auto update

Oh, I've merged it too fast. Sorry...
