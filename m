From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Tue, 25 Apr 2023 08:56:55 +0000
Message-ID: <201027.rc1176217137@nixpkgs.nixlore.dev>
In-Reply-To: <201027.patch.0495725a1f8e@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev> <201027.patch.0495725a1f8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#discussion_r1176217137
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/package-overrides/default.nix b/pkgs/development/compilers/flutter/package-overrides/default.nix
> @@ -0,0 +1,4 @@
> +{ callPackage }:
> +
> +{

is this going to be used? is it just intentionally left empty as we do not need any patches right now?
