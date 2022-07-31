From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uefi-run: init at 0.5.0
Date: Sun, 31 Jul 2022 11:36:35 +0000
Message-ID: <184200.rc933972370@nixpkgs.nixlore.dev>
In-Reply-To: <184200.patch.8cd65084f8d7@nixpkgs.nixlore.dev>
References: <184200@nixpkgs.nixlore.dev> <184200.patch.8cd65084f8d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184200#discussion_r933972370
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7834,6 +7834,12 @@
>      githubId = 42545625;
>      name = "Maas Lalani";
>    };
> +  maddiethecafebabe = {

Please extract this change to a separate commit, see https://github.com/NixOS/nixpkgs/pull/183559 for an example.
