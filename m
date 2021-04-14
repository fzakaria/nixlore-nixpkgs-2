From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Wed, 14 Apr 2021 23:29:48 +0000
Message-ID: <115339.rc613649932@nixpkgs.nixlore.dev>
In-Reply-To: <115339.rc611722407@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev> <115339.rc611722407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#discussion_r613649932
X-GitHub-Login: wizeman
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

The source files don't seem to have a GPL header, so it's not clear. However, the `package.yaml` file says the license is `GPL-3`, so I would just go with `gpl3Only`.
