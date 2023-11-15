From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.ifilter0: init
Date: Wed, 15 Nov 2023 21:37:45 +0000
Message-ID: <214021.rc1394835024@nixpkgs.nixlore.dev>
In-Reply-To: <214021.rc1394788355@nixpkgs.nixlore.dev>
References: <214021@nixpkgs.nixlore.dev> <214021.rc1394788355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214021#discussion_r1394835024
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -164,6 +164,53 @@ rec {
>    */
>    imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
>  
> +  /* Like `filter`, but with an index. O(n) complexity.

I took a stab at writing a bit more extensive docs: https://github.com/NixOS/nixpkgs/pull/214021/commits/7b497dfca2c43993c39fe9de7e9ec3e4af17a458
