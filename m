From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 29 Dec 2022 17:42:58 +0000
Message-ID: <177578.rc1059078206@nixpkgs.nixlore.dev>
In-Reply-To: <177578.patch.e555a7b3d19e@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.patch.e555a7b3d19e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r1059078206
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/3/mono/make-deps.sh b/pkgs/development/tools/godot/3/mono/make-deps.sh
> @@ -0,0 +1,2 @@
> +#!/usr/bin/env bash
> +nix-shell ../../../../../../ -A godot-mono.make-deps --run 'eval "$makeDeps"'

Hrm, this relative path doesn't sit right with me although I'm not sure what would be the correct way to do it. Maybe change to a `-I` once this PR is upstream? Probably not actable now tho
