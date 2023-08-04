From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitm6: init at 0.3.0
Date: Fri, 04 Aug 2023 19:20:56 +0000
Message-ID: <246382.rc1284769323@nixpkgs.nixlore.dev>
In-Reply-To: <246382.patch.81ce09a40f49@nixpkgs.nixlore.dev>
References: <246382@nixpkgs.nixlore.dev> <246382.patch.81ce09a40f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246382#discussion_r1284769323
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1261,6 +1261,12 @@
>      githubId = 56009;
>      name = "Arcadio Rubio García";
>    };
> +  arcayr = {

Put this commit before all others, because this is a dependency of the other one.
