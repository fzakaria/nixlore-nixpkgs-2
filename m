From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redpanda: 22.3.11 -> 22.3.13
Date: Fri, 17 Feb 2023 08:09:55 +0000
Message-ID: <216758.rc1109416847@nixpkgs.nixlore.dev>
In-Reply-To: <216758.patch.ae65fb833581@nixpkgs.nixlore.dev>
References: <216758@nixpkgs.nixlore.dev> <216758.patch.ae65fb833581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216758#discussion_r1109416847
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1417,6 +1417,12 @@
>      githubId = 12958979;
>      name = "Mika Naylor";
>    };
> +  avakhrenev = {

there is probably no need here, but usually adding yourself as a maintainer is done in a separate commit, just in case a commit need to be reverted.
