From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litemdview: init at 0.0.32
Date: Sun, 08 Jan 2023 23:14:42 +0000
Message-ID: <209770.rc1064218400@nixpkgs.nixlore.dev>
In-Reply-To: <209770.patch.22d196641678@nixpkgs.nixlore.dev>
References: <209770@nixpkgs.nixlore.dev> <209770.patch.22d196641678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209770#discussion_r1064218400
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16186,6 +16186,15 @@
>      githubId = 5228243;
>      name = "waelwindows";
>    };
> +  WhiteBlackGoose = {

Please make this a seperate commit **before** the one that adds the package
