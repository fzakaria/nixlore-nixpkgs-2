From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/bit-representation: init
Date: Mon, 09 Oct 2023 22:54:43 +0000
Message-ID: <258834.rc1350935896@nixpkgs.nixlore.dev>
In-Reply-To: <258834.patch.07f43434a40a@nixpkgs.nixlore.dev>
References: <258834@nixpkgs.nixlore.dev> <258834.patch.07f43434a40a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258834#discussion_r1350935896
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -1870,4 +1870,52 @@ runTests {
>      expr = (with types; either int (listOf (either bool str))).description;
>      expected = "signed integer or list of (boolean or string)";
>    };
> +
> +  # BIT REPRESENTATION
> +  testIntRepresentationsParseZero = with int-representations; {

get rid of with
