From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jing-trang: 20151127 -> 20181222
Date: Sat, 27 Nov 2021 09:32:56 +0000
Message-ID: <147487.rc757762107@nixpkgs.nixlore.dev>
In-Reply-To: <147487.rc757752908@nixpkgs.nixlore.dev>
References: <147487@nixpkgs.nixlore.dev> <147487.rc757752908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147487#discussion_r757762107
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/xml/jing-trang/default.nix b/pkgs/tools/text/xml/jing-trang/default.nix
> @@ -1,17 +1,20 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "relaxng";
>      repo = "jing-trang";
> -    rev = "47a0cbdaec2d48824b78a1c19879ac7875509598"; # needed to compile with jdk8
> -    sha256 = "1hhn52z9mv1x9nyvyqnmzg5yrs2lzm9xac7i15izppv02wp32qha";
> +    rev = "V${version}";
> +    sha256 = "sha256-cQ1yd8k8qv8OQxDus1nUU2LUQBswQRXX/Rif88Xl5gY=";
> +    leaveDotGit = true;

I patched the build process so it does not rely on `git`.  `leaveDotGit = true;` is no more needed.
