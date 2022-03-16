From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Wed, 16 Mar 2022 10:21:01 +0000
Message-ID: <147077.rc827843987@nixpkgs.nixlore.dev>
In-Reply-To: <147077.patch.85003ecdbb11@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev> <147077.patch.85003ecdbb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#discussion_r827843987
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -761,4 +761,131 @@ runTests {
>        { a = 3; b = 30; c = 300; }
>      ];
>    };
> +

You could add the example from the docs here.
