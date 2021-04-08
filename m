From: "tomjnixon" <tomjnixon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy: allow overriding in mopidyPackages scope
Date: Thu, 08 Apr 2021 12:53:30 +0000
Message-ID: <118478.rc609666112@nixpkgs.nixlore.dev>
In-Reply-To: <118478.rc609658372@nixpkgs.nixlore.dev>
References: <118478@nixpkgs.nixlore.dev> <118478.rc609658372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118478#discussion_r609666112
X-GitHub-Login: tomjnixon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/default.nix b/pkgs/applications/audio/mopidy/default.nix
> @@ -1,46 +1,39 @@
> -{ newScope, python }:
> +{ lib, pkgs, python }:

I changed it to match other uses of makeScope/makeScope (i found 12) -- if it's an issue I can change it back.
