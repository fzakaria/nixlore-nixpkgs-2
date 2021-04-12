From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Mon, 12 Apr 2021 15:17:09 +0000
Message-ID: <115339.rc611722407@nixpkgs.nixlore.dev>
In-Reply-To: <115339.patch.c30bf7628a46@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev> <115339.patch.c30bf7628a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#discussion_r611722407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/naproche/default.nix b/pkgs/applications/science/logic/naproche/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +
> +  prePatch = "hpack";
> +
> +  homepage = "https://github.com/naproche-community/naproche#readme";
> +  description = "Write formal proofs in natural language and LaTeX";
> +  maintainers = with lib.maintainers; [ NieDzejkob ];
> +  license = lib.licenses.gpl3;

gpl3Only or gpl3Plus?
