From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pritunl-client: init at 1.3.3300.95
Date: Mon, 10 Oct 2022 01:28:32 +0000
Message-ID: <195067.rc990872614@nixpkgs.nixlore.dev>
In-Reply-To: <195067.patch.3556c1807577@nixpkgs.nixlore.dev>
References: <195067@nixpkgs.nixlore.dev> <195067.patch.3556c1807577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195067#discussion_r990872614
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1745,6 +1745,12 @@
>      githubId = 28444296;
>      name = "Benjamin Hougland";
>    };
> +  bigzilla = {

`maintainers-list.nix` should be split on its own commit, with a message:

`maintainers: add bigzilla`
