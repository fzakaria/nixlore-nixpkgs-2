From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jesec-rtorrent: 0.9.8-r15 -> 0.9.8-r16
Date: Mon, 18 Apr 2022 23:40:31 +0000
Message-ID: <169236.rc852485853@nixpkgs.nixlore.dev>
In-Reply-To: <169236.rc852477105@nixpkgs.nixlore.dev>
References: <169236@nixpkgs.nixlore.dev> <169236.rc852477105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169236#discussion_r852485853
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/jesec-rtorrent/rtorrent.nix b/pkgs/tools/networking/p2p/jesec-rtorrent/rtorrent.nix
> @@ -6,8 +6,10 @@
>  , gtest
>  , libtorrent
>  , ncurses
> -, jsonRpcSupport ? true, nlohmann_json

I agree, except for the fact that this was the result of running the file through nixpkgs-fmt -- no formatter will be able to know this (and if Nixpkgs is auto-formatted in the future, this will happen anyways).
