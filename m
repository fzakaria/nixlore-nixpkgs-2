From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/podman: Fix AppArmor support
Date: Thu, 02 Dec 2021 08:07:49 +0000
Message-ID: <146969.rc760844725@nixpkgs.nixlore.dev>
In-Reply-To: <146969.r821160196@nixpkgs.nixlore.dev>
References: <146969@nixpkgs.nixlore.dev> <146969.r821160196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146969#discussion_r760844725
X-GitHub-Login: zowoq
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

Please add yourself as maintainer here or as a member of the `podman` team.
