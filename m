From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plan9port: update darwin inputs
Date: Sun, 24 Jul 2022 15:38:32 +0000
Message-ID: <182352.rc928276226@nixpkgs.nixlore.dev>
In-Reply-To: <182352.patch.8b618c0d5ae6@nixpkgs.nixlore.dev>
References: <182352@nixpkgs.nixlore.dev> <182352.patch.8b618c0d5ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182352#discussion_r928276226
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14009,6 +14009,12 @@
>      githubId = 5978566;
>      name = "Yves-Stan Le Cornec";
>    };
> +  ylh = {

Two things:

1. If you do not plan to be one of the `meta.maintainers` of this package, this is mostly unneeded.
2. Regardless of this, you should put this in a separated commit with the title `maintainers: add myself`
