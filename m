From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Hubot and Mona GitHub fonts
Date: Sat, 12 Nov 2022 10:13:23 +0000
Message-ID: <200758.rc1020742651@nixpkgs.nixlore.dev>
In-Reply-To: <200758.rc1020555709@nixpkgs.nixlore.dev>
References: <200758@nixpkgs.nixlore.dev> <200758.rc1020555709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200758#discussion_r1020742651
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/hubot-sans/default.nix b/pkgs/data/fonts/hubot-sans/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hubot-sans";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {

I tried, but for some reason I couldn't make it working. Had a conversation about that with Dee on Matrix:

![image](https://user-images.githubusercontent.com/252042/201469415-1ee6d788-c463-466d-914f-bf9d93aa870d.png)
