From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gensio: 2.1.7 -> 2.2.1, ser2net: 4.2.1 -> 4.3.0
Date: Sun, 10 Jan 2021 11:56:10 +0000
Message-ID: <108808.rc554556548@nixpkgs.nixlore.dev>
In-Reply-To: <108808.rc554204490@nixpkgs.nixlore.dev>
References: <108808@nixpkgs.nixlore.dev> <108808.rc554204490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108808#discussion_r554556548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gensio/default.nix b/pkgs/development/libraries/gensio/default.nix
> @@ -1,21 +1,41 @@
> [...]
> +      url = "https://github.com/cminyard/gensio/commit/12f6203e6f7aa42172177d7b0870777b605af8d9.patch";
> +      sha256 = "19dr4iacccc4il3asdxkag6cj2yc4bxd8p451syfxdm6289rwxic";
> +    })
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = pname;

I still don't think that we should add this for every package. It should be some intelligent default setting.
