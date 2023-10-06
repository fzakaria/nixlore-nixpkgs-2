From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keyd: add `extraConfig` option
Date: Fri, 06 Oct 2023 14:24:58 +0000
Message-ID: <258189.rc1348793427@nixpkgs.nixlore.dev>
In-Reply-To: <258189@nixpkgs.nixlore.dev>
References: <258189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258189#discussion_r1348793427
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/keyd/default.nix b/pkgs/tools/inputmethods/keyd/default.nix
> @@ -71,7 +71,7 @@ stdenv.mkDerivation {
>    meta = with lib; {
>      description = "A key remapping daemon for linux.";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ peterhoeg ];
> +    maintainers = with maintainers; [ peterhoeg woojiq ];

I think it is better to put this into a separate commit.
