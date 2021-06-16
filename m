From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Wed, 16 Jun 2021 22:58:14 +0000
Message-ID: <102512.rc653108909@nixpkgs.nixlore.dev>
In-Reply-To: <102512.patch.78bed8ce7243@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.patch.78bed8ce7243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r653108909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4097,6 +4097,12 @@
>      githubId = 131599;
>      name = "Martin Weinelt";
>    };
> +  hexchen = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
