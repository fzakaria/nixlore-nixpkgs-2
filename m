From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Tue, 30 Aug 2022 15:11:21 +0000
Message-ID: <188272.rc958611687@nixpkgs.nixlore.dev>
In-Reply-To: <188272.rc958461315@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.rc958461315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r958611687
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomod2nix/update.py b/pkgs/development/tools/gomod2nix/update.py
> @@ -0,0 +1,64 @@
> +#!/usr/bin/env nix-shell

agreed. there is some JSON that's handled and a tiny bit of JSON creation but nothing that isn't trivial with `jq`

although I'm less inclined to keep it python personally
