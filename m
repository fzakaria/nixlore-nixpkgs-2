From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solc: 0.7.4 -> 0.8.2
Date: Thu, 04 Mar 2021 19:05:32 +0000
Message-ID: <115034.rc587741883@nixpkgs.nixlore.dev>
In-Reply-To: <115034.rc587101423@nixpkgs.nixlore.dev>
References: <115034@nixpkgs.nixlore.dev> <115034.rc587101423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115034#discussion_r587741883
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
> @@ -10,69 +20,98 @@ assert z3Support -> z3 != null && lib.versionAtLeast z3.version "4.6.0";
>  assert cvc4Support -> cvc4 != null && cln != null && gmp != null;
>  
>  let
> -  jsoncppVersion = "1.9.4";
> +  jsoncppVersion = "1.9.3";

oh... I wasn't reusing the same jsoncppurl though..
