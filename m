From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tkdiff: init at 5.6
Date: Sun, 08 Oct 2023 13:06:33 +0000
Message-ID: <259340.rc1349694402@nixpkgs.nixlore.dev>
In-Reply-To: <259340.rc1349689384@nixpkgs.nixlore.dev>
References: <259340@nixpkgs.nixlore.dev> <259340.rc1349689384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259340#discussion_r1349694402
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14912,6 +14912,12 @@
>      githubId = 496447;
>      name = "Robert Hensing";
>    };
> +  robert-manchester = {

moved to a separate commit, however, this is the order returned by sort, somewhat surprisingly, using various options (-d, -g, -h, no option) and passes `nix-instantiate --eval maintainers/scripts/check-maintainers-sorted.nix` too.
