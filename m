From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitui: 0.9.1 -> 0.10.1
Date: Mon, 12 Oct 2020 17:53:36 +0000
Message-ID: <97374.rc503447943@nixpkgs.nixlore.dev>
In-Reply-To: <97374.patch.866ce944021d@nixpkgs.nixlore.dev>
References: <97374@nixpkgs.nixlore.dev> <97374.patch.866ce944021d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97374#discussion_r503447943
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gitui/default.nix b/pkgs/applications/version-management/git-and-tools/gitui/default.nix
> @@ -1,24 +1,19 @@
> [...]
> -
> -  cargoSha256 = "14x0m3pq4gapgqaljxdwmr5pk9h209ls95an9xgrq0dj6apyimgx";
> -
> -  buildInputs = stdenv.lib.optionals stdenv.isDarwin [ libiconv Security ];
> -
> +  cargoSha256 = "1454dn7k1fc4yxhbcmx0z3hj9d9srnlc2k1qp707h1vq46ib1rsf";
> +  nativeBuildInputs = [ python3 ];
> +  buildInputs = [ xorg.libxcb ] ++ stdenv.lib.optionals stdenv.isDarwin [ libiconv Security ];

aren't xorg libraries linux only?
