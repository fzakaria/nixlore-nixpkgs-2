From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of remarkable1 cross-compile
Date: Tue, 17 Nov 2020 18:34:03 +0000
Message-ID: <102503.rc525394316@nixpkgs.nixlore.dev>
In-Reply-To: <102503@nixpkgs.nixlore.dev>
References: <102503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102503#discussion_r525394316
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/remarkable/rmToolchain/default.nix b/pkgs/development/tools/misc/remarkable/rmToolchain/default.nix
> @@ -0,0 +1,69 @@
> +{ callPackage, wrapBintoolsWith, wrapCCWith, runCommand, buildPackages }:

Do not need/want any of this, as discussed.
