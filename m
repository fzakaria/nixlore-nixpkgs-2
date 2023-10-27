From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: fix also .so names in darwin
Date: Fri, 27 Oct 2023 19:40:09 +0000
Message-ID: <202575.rc1374978874@nixpkgs.nixlore.dev>
In-Reply-To: <202575.rc1243668516@nixpkgs.nixlore.dev>
References: <202575@nixpkgs.nixlore.dev> <202575.rc1243668516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202575#discussion_r1374978874
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh b/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh
> @@ -36,5 +36,5 @@ fixDarwinDylibNames() {
>  
>  fixDarwinDylibNamesIn() {
>      local dir="$1"
> -    fixDarwinDylibNames $(find "$dir" -name "*.dylib")
> +    fixDarwinDylibNames $(find "$dir" -name "*.dylib" -o -name "*.so")

There's no diff in your suggestion compared to mine
