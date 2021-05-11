From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtorrent-jesec: init at 0.9.8-r11
Date: Tue, 11 May 2021 15:38:08 +0000
Message-ID: <121058.rc630295298@nixpkgs.nixlore.dev>
In-Reply-To: <121058.rc629725000@nixpkgs.nixlore.dev>
References: <121058@nixpkgs.nixlore.dev> <121058.rc629725000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121058#discussion_r630295298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/rtorrent-jesec/default.nix b/pkgs/tools/networking/p2p/rtorrent-jesec/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, libtorrent-jesec
> +, cacert
> +, curl
> +, ncurses
> +, xmlrpc_c
> +, nlohmann_json
> +, xmlRpcSupport ? true
> +, jsonRpcSupport ? true

We usually do not include such options because it increases complexity and the options are not often tested.
