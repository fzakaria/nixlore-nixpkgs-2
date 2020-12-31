From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Thu, 31 Dec 2020 22:37:09 +0000
Message-ID: <105877.rc550701064@nixpkgs.nixlore.dev>
In-Reply-To: <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r550701064
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -39,19 +42,22 @@ let
>        iris = callPackage ../development/coq-modules/iris {};
>        ltac2 = callPackage ../development/coq-modules/ltac2 {};
>        math-classes = callPackage ../development/coq-modules/math-classes { };
> -      inherit (callPackage ../development/coq-modules/mathcomp {})
> -        mathcomp_ mathcomp-config

Is there any advice for users of the `mathcomp_` function in order to write code compatible with revisions of nixpkgs before and after this refactoring?
