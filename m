From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {jam,ftjam}: fix cross-compiling and refactor
Date: Sat, 03 Sep 2022 01:42:14 +0000
Message-ID: <189487.rc962084228@nixpkgs.nixlore.dev>
In-Reply-To: <189487.patch.9b067c31fc4a@nixpkgs.nixlore.dev>
References: <189487@nixpkgs.nixlore.dev> <189487.patch.9b067c31fc4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189487#discussion_r962084228
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5625,6 +5625,16 @@
>      githubId = 510202;
>      name = "Ismaël Bouya";
>    };
> +  impl = {

`maintainer-list.nix` should be updated in a separate commit.

Do not open a pull request, only split this patch in a separate commit

https://stackoverflow.com/questions/6217156/break-a-previous-commit-into-multiple-commits
