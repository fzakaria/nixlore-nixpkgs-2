From: "patwid" <patwid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strings: add escapeQuery for url encoding
Date: Fri, 03 Mar 2023 17:34:06 +0000
Message-ID: <219235.rc1124799686@nixpkgs.nixlore.dev>
In-Reply-To: <219235.rc1123813458@nixpkgs.nixlore.dev>
References: <219235@nixpkgs.nixlore.dev> <219235.rc1123813458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219235#discussion_r1124799686
X-GitHub-Login: patwid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -347,6 +347,11 @@ runTests {
>      expected = "Hello\\x20World";
>    };
>  
> +  testEscapeQuery = {
> +    expr = strings.escapeQuery "Hello World";

Agreed, added some more tests.
