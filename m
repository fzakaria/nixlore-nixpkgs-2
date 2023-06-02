From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: init at 0.9.2
Date: Fri, 02 Jun 2023 21:25:59 +0000
Message-ID: <234977.rc1214856429@nixpkgs.nixlore.dev>
In-Reply-To: <234977.rc1214744427@nixpkgs.nixlore.dev>
References: <234977@nixpkgs.nixlore.dev> <234977.rc1214744427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234977#discussion_r1214856429
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/livebook/default.nix b/pkgs/servers/web-apps/livebook/default.nix
> @@ -0,0 +1,45 @@
> +# Created with inspiration from https://github.com/hauleth/nix-elixir/blob/master/pkgs/livebook.nix

Also it might help future maintainers in case something breaks here, upstream might have fixes.

There is another occurence in nixpkgs, from the same repo actually ( i wrote it). I put it because we struggled so much around an issue and upstream provided great hints at the solution.

Personally i think comments are there to help developpers, so anything going in that direction is faire game.

I would suggest to keep it, but if there is policy somewhere that emerges against it, then we can definitely remove it.
