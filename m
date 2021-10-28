From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uim: 1.8.8 -> 1.8.9.b.20210104
Date: Thu, 28 Oct 2021 17:44:13 +0000
Message-ID: <143408.rc738617503@nixpkgs.nixlore.dev>
In-Reply-To: <143408.rc738528926@nixpkgs.nixlore.dev>
References: <143408@nixpkgs.nixlore.dev> <143408.rc738528926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143408#discussion_r738617503
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/uim/default.nix b/pkgs/tools/inputmethods/uim/default.nix
> @@ -38,15 +38,15 @@ assert withFFI -> libffi != null;
> [...]
> -  version = "1.8.8";
> +  version = "1.8.9.b.20210104";
>    pname = "uim";
>  
>    src = fetchFromGitHub {
>      owner = "uim";
>      repo = "uim";
>      rev = "2c0958c9c505a87e70e344c2192e2e5123c71ea5";

The original project didn't release a new package

https://github.com/uim/uim/releases
