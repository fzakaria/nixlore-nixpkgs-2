From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Mon, 29 Aug 2022 22:14:51 +0000
Message-ID: <188354.rc957837836@nixpkgs.nixlore.dev>
In-Reply-To: <188354.rc957658289@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev> <188354.rc957658289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#discussion_r957837836
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -1206,4 +1206,15 @@ runTests {
> [...]
> +    expected = [ ./testData/files/itchy.scratchy ];
> +  };
> +
> +  testFindSuffix = {
> +    expr = filesystem.findSuffix ".scratchy" ./testData/files;
> +    expected = [ ./testData/files/itchy.scratchy ];
> +  };
> +

Could you move the new file into a subdirectory?
