From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yed: unmark broken
Date: Mon, 23 Nov 2020 14:55:50 +0000
Message-ID: <104572.rc528761586@nixpkgs.nixlore.dev>
In-Reply-To: <104572@nixpkgs.nixlore.dev>
References: <104572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104572#discussion_r528761586
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/darwin/default.nix b/pkgs/development/compilers/openjdk/darwin/default.nix
> @@ -50,6 +50,7 @@ let
>  
>      passthru = {
>        home = jdk;
> +      inherit gtk3;

Oh and please add a comment here explaining the situation, and indicating that gtk3 is not an input of this package.
