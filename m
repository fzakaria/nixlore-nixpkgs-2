From: "leonardp" <leonardp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phppgadmin: init at 7.13.0; nixos/phppgadmin: added phppgadmin module using php-fpm and nginx
Date: Fri, 08 Jul 2022 05:50:58 +0000
Message-ID: <115328.c1178581752@nixpkgs.nixlore.dev>
In-Reply-To: <115328@nixpkgs.nixlore.dev>
References: <115328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115328#issuecomment-1178581752
X-GitHub-Login: leonardp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Thanks for coming back to this. I am still interested in getting this merged.

I've had a look at some other modules and my plan was to rewrite the webserver part analogous to [dokuwiki.nix](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/nixos/modules/services/web-apps/dokuwiki.nix#L260) (i.e. add a `cfg.webserver` option and get rid of the `mkOverride`). Would that be ok?

Any other suggestions/comments from your side are very welcome.

I think I'll find time to do update the PR in the week after next.
