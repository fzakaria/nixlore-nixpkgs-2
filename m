From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dill: 0.3.1.1 -> 0.3.4
Date: Tue, 06 Jul 2021 00:02:38 +0000
Message-ID: <129023.rc664160493@nixpkgs.nixlore.dev>
In-Reply-To: <129023.patch.1bec00a41183@nixpkgs.nixlore.dev>
References: <129023@nixpkgs.nixlore.dev> <129023.patch.1bec00a41183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129023#discussion_r664160493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dill/default.nix b/pkgs/development/python-modules/dill/default.nix
> @@ -1,37 +1,45 @@
> [...]
> -      --ignore-files="test_classdef" \
> -      --ignore-files="test_objects" \
> -      --ignore-files="test_selected" \
> -      --exclude="test_the_rest" \
> -      --exclude="test_importable"
> -  '';
> -  # Tests seem to fail because of import pathing and referencing items/classes in modules.
> -  # Seems to be a Nix/pathing related issue, not the codebase, so disabling failing tests.

Should we preserve this comment?
