From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-watcom-v2-unwrapped: unstable-2022-05-04 -> unstable-2022-05-25
Date: Tue, 02 Aug 2022 12:21:44 +0000
Message-ID: <174466.rc935515046@nixpkgs.nixlore.dev>
In-Reply-To: <174466.rc933359820@nixpkgs.nixlore.dev>
References: <174466@nixpkgs.nixlore.dev> <174466.rc933359820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174466#discussion_r935515046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/open-watcom/v2.nix b/pkgs/development/compilers/open-watcom/v2.nix
> @@ -12,14 +12,14 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "open-watcom-v2";

I think that might be missing pname which is also not great. Using passthru would be alright, I think. I don't know a better way right now other than hardcoding.
