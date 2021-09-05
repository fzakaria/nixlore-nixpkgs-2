From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-lsp: 10.0.0 -> 11.0.0
Date: Sun, 05 Sep 2021 01:57:16 +0000
Message-ID: <136678.rc702351219@nixpkgs.nixlore.dev>
In-Reply-To: <136678.patch.5f84dad75d24@nixpkgs.nixlore.dev>
References: <136678@nixpkgs.nixlore.dev> <136678.patch.5f84dad75d24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136678#discussion_r702351219
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kak-lsp/default.nix b/pkgs/tools/misc/kak-lsp/default.nix
> @@ -2,22 +2,22 @@
> [...]
>  
>    buildInputs = lib.optional stdenv.isDarwin [ Security ];
>  
>    meta = with lib; {
>      description = "Kakoune Language Server Protocol Client";
> -    homepage = "https://github.com/ul/kak-lsp";
> +    homepage = "https://github.com/kak-lsp/kak-lsp";
>      license = with licenses; [ unlicense /* or */ mit ];

I would suggest to remove the `/* or */` part. But it is merely cosmetical.
