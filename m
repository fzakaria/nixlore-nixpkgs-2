From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jesec-rtorrent: 0.9.8-r15 -> 0.9.8-r16
Date: Mon, 18 Apr 2022 23:17:46 +0000
Message-ID: <169236.rc852477105@nixpkgs.nixlore.dev>
In-Reply-To: <169236.patch.69e661230508@nixpkgs.nixlore.dev>
References: <169236@nixpkgs.nixlore.dev> <169236.patch.69e661230508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169236#discussion_r852477105
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/jesec-rtorrent/rtorrent.nix b/pkgs/tools/networking/p2p/jesec-rtorrent/rtorrent.nix
> @@ -6,8 +6,10 @@
>  , gtest
>  , libtorrent
>  , ncurses
> -, jsonRpcSupport ? true, nlohmann_json

There is no reason to split this line.

The reason for this is obvious: the first is a Boolean argument that controls the insertion of the second one as a dependency.
