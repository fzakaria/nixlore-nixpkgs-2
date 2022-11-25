From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Fri, 25 Nov 2022 10:45:21 +0000
Message-ID: <117126.rc1032271291@nixpkgs.nixlore.dev>
In-Reply-To: <117126.rc1032157197@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.rc1032157197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1032271291
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/mastodon/mastodon-std.nix b/nixos/tests/web-apps/mastodon/mastodon-std.nix
> @@ -9,8 +9,8 @@ let
>    '';
>  
>    hosts = ''
> -    192.168.2.10 ca.local
> -    192.168.2.11 mastodon.local

It is easier to navigate the configuration by IP-addresses:
192.168.2.10x - databases and nginx
192.168.2.20x - mastodon service and client
