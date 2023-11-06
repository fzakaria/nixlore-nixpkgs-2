From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Mon, 06 Nov 2023 19:25:37 +0000
Message-ID: <239722.rc1383860255@nixpkgs.nixlore.dev>
In-Reply-To: <239722.rc1362888914@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev> <239722.rc1362888914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#discussion_r1383860255
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -687,6 +687,47 @@ rec {
> [...]
> +
> +     Example:
> +       allUnique [ 3 2 3 4 ]
> +       => false
> +       allUnique [ 3 2 4 1 ]
> +       => true
> +   */
> +  allUnique = lst: (builtins.length (unique lst) == builtins.length lst);

I think let's leave the code as it is currently. It's unlikely for this to matter much :)
