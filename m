From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Mon, 23 May 2022 07:28:50 +0000
Message-ID: <173949.rc879107705@nixpkgs.nixlore.dev>
In-Reply-To: <173949.rc878893010@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev> <173949.rc878893010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#discussion_r879107705
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -312,6 +312,34 @@ runTests {
>      expected = true;
>    };
>  
> +  testToInt = testAllTrue [

ok actually apparently this is expected behavior according to NixOS/nix#5564. I'm not sure how to implement these tests otherwise. Maybe @edolstra has some insight on how to best move forward?
