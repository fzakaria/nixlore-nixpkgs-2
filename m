From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Mon, 15 Aug 2022 08:28:53 +0000
Message-ID: <186484.rc945521782@nixpkgs.nixlore.dev>
In-Reply-To: <186484.rc945184392@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.rc945184392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r945521782
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
> @@ -29,11 +29,12 @@ with lib.systems.doubles; lib.runTests {
>    testfreebsd = mseteq freebsd [ "i686-freebsd" "x86_64-freebsd" ];
>    testgenode = mseteq genode [ "aarch64-genode" "i686-genode" "x86_64-genode" ];
>    testredox = mseteq redox [ "x86_64-redox" ];
> +  testserenity = mseteq serenity [ "i686-serenity" ];

This was an easy change that I had just not gotten around to yet. Done :)
