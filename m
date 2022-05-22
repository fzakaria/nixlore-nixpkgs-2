From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Sun, 22 May 2022 20:44:21 +0000
Message-ID: <173949.rc878923332@nixpkgs.nixlore.dev>
In-Reply-To: <173949.rc878893010@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev> <173949.rc878893010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#discussion_r878923332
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

This should be possible via tryEval. It's done for `toInt` later to demonstrate the functionality of tryEval itself. 

Example: https://github.com/NixOS/nixpkgs/blob/79196b6ab885df354dc8c31f9dbbf1ed28c76f17/lib/tests/misc.nix#L405

I'll try and make this change tonight.
