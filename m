From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love: updates, fetch from GitHub, refactor name to pname + version, etc
Date: Sat, 15 Jan 2022 09:40:40 +0000
Message-ID: <155069.rc785290999@nixpkgs.nixlore.dev>
In-Reply-To: <155069.rc785274953@nixpkgs.nixlore.dev>
References: <155069@nixpkgs.nixlore.dev> <155069.rc785274953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155069#discussion_r785290999
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/love/0.9.nix b/pkgs/development/interpreters/love/0.9.nix
> @@ -6,11 +6,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "love";
> -  version = "0.9.1";
> +  version = "0.9.2";

What do you mean «use»? I hope nobody writes new code for them, but old published game for those have to be run with a roughly correct version
