From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] capstone: 4.0.2 -> 5.0.1
Date: Sat, 05 Aug 2023 15:44:57 +0000
Message-ID: <245527.rc1285077529@nixpkgs.nixlore.dev>
In-Reply-To: <245527.patch.4b35e53ffda3@nixpkgs.nixlore.dev>
References: <245527@nixpkgs.nixlore.dev> <245527.patch.4b35e53ffda3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245527#discussion_r1285077529
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/capstone/default.nix b/pkgs/development/libraries/capstone/default.nix
> @@ -7,15 +7,22 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "capstone";
> -  version = "4.0.2";
> +  version = "5.0-post1";

Does it make sense to use 5.0-post1 if it has the same code as 5.0 (since post1 only exists because an unrelated "Capstone 5.0" was already uploaded on pypi before)? Just a question.
