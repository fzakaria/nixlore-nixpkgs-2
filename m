From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Improve error from `stdenv` when `srcs` is used with colliding directories
Date: Sun, 29 Jan 2023 09:29:03 +0000
Message-ID: <211910.rc1089910674@nixpkgs.nixlore.dev>
In-Reply-To: <211910.rc1089786997@nixpkgs.nixlore.dev>
References: <211910@nixpkgs.nixlore.dev> <211910.rc1089786997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211910#discussion_r1089910674
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -995,10 +995,18 @@ _defaultUnpack() {
>  
>      if [ -d "$fn" ]; then
>  
> +        destination="$(stripHash "$fn")"

Done.
