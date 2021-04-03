From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] tracker: 3.0.3 -> 3.1.1
Date: Sat, 03 Apr 2021 07:39:06 +0000
Message-ID: <118365.rc606632840@nixpkgs.nixlore.dev>
In-Reply-To: <118365.rc606513301@nixpkgs.nixlore.dev>
References: <118365@nixpkgs.nixlore.dev> <118365.rc606513301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118365#discussion_r606632840
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -29,20 +29,21 @@
> [...]
>    };
>  
>    patches = [
>      (substituteAll {
>        src = ./fix-paths.patch;
>        inherit asciidoc;
>      })
> +    ./fix-docs.patch

Not yet, I have created this patch on my own.
