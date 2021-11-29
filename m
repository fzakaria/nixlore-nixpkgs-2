From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: winterqt -> winter
Date: Mon, 29 Nov 2021 01:26:47 +0000
Message-ID: <147791.rc757986289@nixpkgs.nixlore.dev>
In-Reply-To: <147791.patch.e1486feead37@nixpkgs.nixlore.dev>
References: <147791@nixpkgs.nixlore.dev> <147791.patch.e1486feead37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147791#discussion_r757986289
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/jesec-rtorrent/rtorrent.nix b/pkgs/tools/networking/p2p/jesec-rtorrent/rtorrent.nix
> @@ -6,8 +6,10 @@
> [...]
>  , libtorrent
>  , ncurses
> -, jsonRpcSupport ? true, nlohmann_json
> -, xmlRpcSupport ? true, xmlrpc_c
> +, jsonRpcSupport ? true
> +, nlohmann_json
> +, xmlRpcSupport ? true
> +, xmlrpc_c

Please remove these unrelated changes.
