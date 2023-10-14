From: "kidonng" <kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox fails to load cursors on Wayland
Date: Sat, 14 Oct 2023 12:50:29 +0000
Message-ID: <207339.c1762886124@nixpkgs.nixlore.dev>
In-Reply-To: <207339@nixpkgs.nixlore.dev>
References: <207339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207339#issuecomment-1762886124
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kidonng this is rejected by nix with `error: undefined variable 'runCommandLocal'`. Should this be added to configuration.nix or is this meant for home-manager?

It's one of the [trivial builders](https://ryantm.github.io/nixpkgs/builders/trivial-builders/#trivial-builder-runCommandLocal) in Nixpkgs, I have edited my comment to make it clear to call it with `pkgs.runCommandLocal`.

As long as the output is in `$XCURSOR_PATH`, it doesn't matter how you install the package (system packages, user packages, nix-profile, home-manager, etc.)
