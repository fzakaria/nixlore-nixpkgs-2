From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add isMachO helper function
Date: Fri, 13 Aug 2021 20:36:30 +0000
Message-ID: <133808.rc688767624@nixpkgs.nixlore.dev>
In-Reply-To: <133808.patch.95fa04c88964@nixpkgs.nixlore.dev>
References: <133808@nixpkgs.nixlore.dev> <133808.patch.95fa04c88964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133808#discussion_r688767624
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -199,6 +199,29 @@ isELF() {
>      if [ "$magic" = $'\177ELF' ]; then return 0; else return 1; fi
>  }
>  
> +# Return success if the specified file is a Mach-O object.
> +isMACHO() {

```suggestion
isMachO() {
```
