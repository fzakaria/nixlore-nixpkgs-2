From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo-migrator: add migration from 12 to 13
Date: Tue, 24 Jan 2023 22:18:55 +0000
Message-ID: <209304.rc1086000781@nixpkgs.nixlore.dev>
In-Reply-To: <209304.rc1085905937@nixpkgs.nixlore.dev>
References: <209304@nixpkgs.nixlore.dev> <209304.rc1085905937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209304#discussion_r1086000781
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/kubo-migrator/src.nix b/pkgs/applications/networking/kubo-migrator/src.nix
> @@ -0,0 +1,42 @@
> [...]
> +      hash = "sha256-YkFtFsYueCd24WsRINq7Q5wvFjoIVAqlN9yy9y6kNrw=";
> +    })
> +    (fetchpatch {
> +      name = "fix-fs-repo-11-to-12.patch";
> +      url = "https://github.com/ipfs/fs-repo-migrations/pull/163/commits/408f58ffdf9869bcb51cd4d8d99d5aefd65df593.patch";
> +      hash = "sha256-IkRkwNVDLSU8wWmtFuxM5H0g6Jkkso/i8k5XmjMrLA8=";
> +    })
> +  ];

Why? Your PR is not going to disappear. How would committing the patch to Nixpkgs be better?
