From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Thu, 07 Jan 2021 15:47:03 +0000
Message-ID: <105877.rc553411317@nixpkgs.nixlore.dev>
In-Reply-To: <105877.rc550701064@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.rc550701064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r553411317
X-GitHub-Login: CohenCyril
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

I added a comment here: https://github.com/NixOS/nixpkgs/blob/b0bd1aae6163b85989b8028b25b058fdb1eed9ab/pkgs/development/coq-modules/mathcomp/default.nix#L9-L12
