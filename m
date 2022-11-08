From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-open-on-gh: 2.2.0 -> 2.3.0
Date: Tue, 08 Nov 2022 12:02:43 +0000
Message-ID: <200161.rc1016532675@nixpkgs.nixlore.dev>
In-Reply-To: <200161.patch.48043e4cb1bd@nixpkgs.nixlore.dev>
References: <200161@nixpkgs.nixlore.dev> <200161.patch.48043e4cb1bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200161#discussion_r1016532675
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-open-on-gh/default.nix b/pkgs/tools/text/mdbook-open-on-gh/default.nix
> @@ -2,25 +2,16 @@
> [...]
> +  version = "2.3.0";
>  
>    src = fetchFromGitHub {
>      owner = "badboy";
>      repo = pname;
> -    rev = "2.2.0";
> -    hash = "sha256-x7ESuXoF5dYnJZpgDyYliVixCG4w/VX/Vhm3VqxsiEI=";
> +    rev = "${version}";

```suggestion
    rev = version;
```
