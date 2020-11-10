From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell: Add hoogle option to developPackage
Date: Tue, 10 Nov 2020 14:45:18 +0000
Message-ID: <103061.rc520616975@nixpkgs.nixlore.dev>
In-Reply-To: <103061.patch.29dc1276c9ed@nixpkgs.nixlore.dev>
References: <103061@nixpkgs.nixlore.dev> <103061.patch.29dc1276c9ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103061#discussion_r520616975
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -87,6 +87,26 @@ runTests {
>      expected = true;
>    };
>  
> +  testComposeExtensionss0 = {

Thanks for adding tests!
