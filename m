From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: cleanup of "inherit version;"
Date: Thu, 15 Jul 2021 22:16:23 +0000
Message-ID: <130196.rc670840207@nixpkgs.nixlore.dev>
In-Reply-To: <130196.rc670202403@nixpkgs.nixlore.dev>
References: <130196@nixpkgs.nixlore.dev> <130196.rc670202403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130196#discussion_r670840207
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
> @@ -1,23 +1,19 @@
> [...]
> +  version = "5.8";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/zsh/zsh-${version}.tar.xz";
>      sha256 = "09yyaadq738zlrnlh1hd3ycj1mv3q5hh4xl1ank70mjnqm6bbi6w";
>    };
>  
> +  documentation = fetchurl {

it is used in line 35
