From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glasstty-ttf: init at 2018-08-07
Date: Sat, 24 Sep 2022 16:53:41 +0000
Message-ID: <192787.rc979274028@nixpkgs.nixlore.dev>
In-Reply-To: <192787.rc979272658@nixpkgs.nixlore.dev>
References: <192787@nixpkgs.nixlore.dev> <192787.rc979272658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192787#discussion_r979274028
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/glasstty-ttf/default.nix b/pkgs/data/fonts/glasstty-ttf/default.nix
> @@ -0,0 +1,19 @@
> +{ runCommand, fetchurl, lib }:
> +runCommand "glasstty-ttf" {
> +  src = fetchurl {
> +    meta = with lib; {

What do you mean by "possibly to accidentally mutate the data"? You mean if somebody changes the postFetch without updating the hash?  Why would they do that when it's so simple?  Do you think it would get through review?
