From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/podman: Fix AppArmor support
Date: Sat, 11 Dec 2021 17:15:19 +0000
Message-ID: <146969.rc767174425@nixpkgs.nixlore.dev>
In-Reply-To: <146969.rc760844725@nixpkgs.nixlore.dev>
References: <146969@nixpkgs.nixlore.dev> <146969.rc760844725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146969#discussion_r767174425
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman-apparmor.nix b/nixos/tests/podman-apparmor.nix
> @@ -0,0 +1,63 @@
> +# This test runs podman and checks AppArmor default confinement
> +
> +import ./make-test-python.nix (
> +  { pkgs, lib, ... }: {
> +    name = "podman";
> +    meta = {
> +      maintainers = lib.teams.podman.members;

Feels maybe too ambitious to add myself to the team (yet), so I just added myself to this test.
