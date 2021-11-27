From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jing-trang: 20151127 -> 20181222
Date: Sat, 27 Nov 2021 07:35:35 +0000
Message-ID: <147487.rc757752908@nixpkgs.nixlore.dev>
In-Reply-To: <147487.patch.5c6b06b079ec@nixpkgs.nixlore.dev>
References: <147487@nixpkgs.nixlore.dev> <147487.patch.5c6b06b079ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147487#discussion_r757752908
X-GitHub-Login: bjornfor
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

Is leaveDotGit reproducible? (I think not.)
