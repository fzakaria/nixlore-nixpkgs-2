From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Fri, 25 Nov 2022 09:16:55 +0000
Message-ID: <117126.rc1032157197@nixpkgs.nixlore.dev>
In-Reply-To: <117126@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1032157197
X-GitHub-Login: turion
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

Are the ips of any particular importance? If not, why not keep the old ones and reuse them in the other test?
