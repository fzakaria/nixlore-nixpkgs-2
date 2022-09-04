From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: 3.5.0 -> 3.6.0
Date: Sun, 04 Sep 2022 19:03:22 +0000
Message-ID: <189194.rc962355983@nixpkgs.nixlore.dev>
In-Reply-To: <189194.patch.a3c3acf76b12@nixpkgs.nixlore.dev>
References: <189194@nixpkgs.nixlore.dev> <189194.patch.a3c3acf76b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189194#discussion_r962355983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildbot/default.nix b/pkgs/development/python-modules/buildbot/default.nix
> @@ -78,11 +78,6 @@ let
>        # This patch disables the test that tries to read /etc/os-release which
>        # is not accessible in sandboxed builds.
>        ./skip_test_linux_distro.patch
> -      (fetchpatch{

Please remove the unused fetchpatch from inputs.
