From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewall: move rpfilter to mangle.PREROUTING to fix conntrack
Date: Tue, 04 Oct 2022 17:59:05 +0000
Message-ID: <110197.c1267360812@nixpkgs.nixlore.dev>
In-Reply-To: <110197@nixpkgs.nixlore.dev>
References: <110197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110197#issuecomment-1267360812
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably also remove
> 
> https://github.com/NixOS/nixpkgs/blob/d51fd786208f51fbaf36099778a942b915515adf/nixos/modules/services/networking/wg-quick.nix#L331-L333
> 
> since this PR fixes the issue.

I was suggesting doing this in this PR
