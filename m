From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: rename examples.nix to all.nix, include alias
Date: Tue, 31 May 2022 13:50:39 +0000
Message-ID: <175341.rc885666131@nixpkgs.nixlore.dev>
In-Reply-To: <175341.patch.a3a8eb0b7666@nixpkgs.nixlore.dev>
References: <175341@nixpkgs.nixlore.dev> <175341.patch.a3a8eb0b7666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175341#discussion_r885666131
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -6,7 +6,7 @@ rec {
>    parse = import ./parse.nix { inherit lib; };
>    inspect = import ./inspect.nix { inherit lib; };
>    platforms = import ./platforms.nix { inherit lib; };
> -  examples = import ./examples.nix { inherit lib; };
> +  examples = import ./all.nix { inherit lib; };

This is a big no, as explained by @Ericson2314.
We can tolerate a vague name sometimes, but we can not have factually incorrect ones.
