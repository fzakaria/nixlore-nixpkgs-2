From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make QMK actually work as per the official documentation
Date: Wed, 21 Jul 2021 10:55:30 +0000
Message-ID: <130847.rc673870770@nixpkgs.nixlore.dev>
In-Reply-To: <130847.rc673524357@nixpkgs.nixlore.dev>
References: <130847@nixpkgs.nixlore.dev> <130847.rc673524357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130847#discussion_r673870770
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
> @@ -27,13 +40,23 @@ buildPythonApplication rec {
>      appdirs
>      argcomplete
>      colorama
> -    dotty-dict
> +    #dotty-dict # See https://pypi.org/project/qmk-dotty-dict/

I'd rather keep this commented so that on the next update when qmk-dotty-dict becomes dotty-dict again, it's easier to make things work
