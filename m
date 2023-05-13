From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _3llo: use ruby 3.1
Date: Sat, 13 May 2023 23:24:27 +0000
Message-ID: <231751.rc1193051026@nixpkgs.nixlore.dev>
In-Reply-To: <231751.patch.03c44f43f907@nixpkgs.nixlore.dev>
References: <231751@nixpkgs.nixlore.dev> <231751.patch.03c44f43f907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231751#discussion_r1193051026
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/3llo/default.nix b/pkgs/tools/misc/3llo/default.nix
> @@ -1,8 +1,8 @@
> -{ lib, ruby_3_0, bundlerApp, fetchpatch }:
> +{ lib, ruby_3_1, bundlerApp }:
>  
>  bundlerApp {
>    pname = "3llo";
> -  ruby = ruby_3_0;
> +  ruby = ruby_3_1;

would this work?
```suggestion
```
