From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-slack: 2019-08-19 - 2020-09-22
Date: Fri, 25 Sep 2020 09:06:29 +0000
Message-ID: <98451.rc494852421@nixpkgs.nixlore.dev>
In-Reply-To: <98451.rc494848467@nixpkgs.nixlore.dev>
References: <98451@nixpkgs.nixlore.dev> <98451.rc494848467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98451#discussion_r494852421
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-slack/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-slack/default.nix
> @@ -1,14 +1,13 @@
>  { stdenv, fetchFromGitHub, pidgin, pkgconfig }:
>  
>  stdenv.mkDerivation {
> -  pname = "purple-slack-unstable";

Didn't notice that at all. Fixed in latest commit
