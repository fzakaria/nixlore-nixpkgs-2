From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Yggdrasil manual section
Date: Sat, 30 May 2020 19:08:54 +0000
Message-ID: <89209.rc432879499@nixpkgs.nixlore.dev>
In-Reply-To: <89209.patch.24a68bf1607d@nixpkgs.nixlore.dev>
References: <89209@nixpkgs.nixlore.dev> <89209.patch.24a68bf1607d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89209#discussion_r432879499
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/yggdrasil.nix b/nixos/tests/yggdrasil.nix
> @@ -1,126 +1,163 @@
>  let
>    aliceIp6 = "200:3b91:b2d8:e708:fbf3:f06:fdd5:90d0";
>    aliceKeys = {
> -    EncryptionPublicKey = "13e23986fe76bc3966b42453f479bc563348b7ff76633b7efcb76e185ec7652f";
> -    EncryptionPrivateKey = "9f86947b15e86f9badac095517a1982e39a2db37ca726357f95987b898d82208";
> -    SigningPublicKey = "e2c43349083bc1e998e4ec4535b4c6a8f44ca9a5a8e07336561267253b2be5f4";
> -    SigningPrivateKey = "fe3add8da35316c05f6d90d3ca79bd2801e6ccab6d37e5339fef4152589398abe2c43349083bc1e998e4ec4535b4c6a8f44ca9a5a8e07336561267253b2be5f4";
> +    EncryptionPublicKey =

I would avoid running `nixfmt` in this PR, it makes reviewing harder (and it's not an officially agreed upon formatting tool)
