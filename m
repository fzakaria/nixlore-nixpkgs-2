From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jesec-rtorrent: 0.9.8-r15 -> 0.9.8-r16
Date: Tue, 19 Apr 2022 02:01:10 +0000
Message-ID: <169236.rc852533382@nixpkgs.nixlore.dev>
In-Reply-To: <169236.rc852477105@nixpkgs.nixlore.dev>
References: <169236@nixpkgs.nixlore.dev> <169236.rc852477105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169236#discussion_r852533382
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

This was the only thing the formatter found? Six lines in a diff that worsens the legibility of a code?
And people ask why I don't like them...

Also formatters are not to be the last word. Machines are meant to help us, not us to help them.
