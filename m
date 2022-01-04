From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bird-lg : add package and create service
Date: Tue, 04 Jan 2022 22:16:01 +0000
Message-ID: <153481.rc778423771@nixpkgs.nixlore.dev>
In-Reply-To: <153481.r844052727@nixpkgs.nixlore.dev>
References: <153481@nixpkgs.nixlore.dev> <153481.r844052727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153481#discussion_r778423771
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bird/bird-lg.nix b/pkgs/servers/bird/bird-lg.nix
> @@ -0,0 +1,49 @@
> +{ buildGoModule, fetchFromGitHub, lib }:
> +let
> +  generic = { mod, vendorSha, runTests ? true }:

It'd be nice if both binairies could end up in the same package. No idea what's the best approach to do this though.
