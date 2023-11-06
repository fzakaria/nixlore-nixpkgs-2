From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Mon, 06 Nov 2023 19:25:54 +0000
Message-ID: <239722.rc1383860630@nixpkgs.nixlore.dev>
In-Reply-To: <239722.rc1362890949@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev> <239722.rc1362890949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#discussion_r1383860630
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -687,6 +687,47 @@ rec {
> [...]
> +       => false
> +       allUnique [ 3 2 4 1 ]
> +       => true
> +   */
> +  allUnique = lst: (builtins.length (unique lst) == builtins.length lst);
> +
> +  /* Check unique elements by sorting the list with a comparator and checking uniqueness with the previous element.
> +     O(n) complexity on top of `sort`.

(unmarked this as resolved since it's not done yet)
