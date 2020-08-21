From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: fix build
Date: Fri, 21 Aug 2020 18:42:03 +0000
Message-ID: <95918.rc474865300@nixpkgs.nixlore.dev>
In-Reply-To: <95918.patch.bc000537f8a9@nixpkgs.nixlore.dev>
References: <95918@nixpkgs.nixlore.dev> <95918.patch.bc000537f8a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95918#discussion_r474865300
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildbot/default.nix b/pkgs/development/python-modules/buildbot/default.nix
> @@ -73,6 +73,11 @@ let
>        # This patch disables the test that tries to read /etc/os-release which
>        # is not accessible in sandboxed builds.
>        ./skip_test_linux_distro.patch
> +      (fetchpatch {

```suggestion

      # fix for the latest SQLAlchemy
      (fetchpatch {
```
