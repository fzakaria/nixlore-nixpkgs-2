From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onagre: fix add dependencies and wrap binary
Date: Sat, 28 Oct 2023 12:26:42 +0000
Message-ID: <235072.rc1375245330@nixpkgs.nixlore.dev>
In-Reply-To: <235072.rc1374327484@nixpkgs.nixlore.dev>
References: <235072@nixpkgs.nixlore.dev> <235072.rc1374327484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235072#discussion_r1375245330
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onagre/default.nix b/pkgs/applications/misc/onagre/default.nix
> @@ -27,14 +35,35 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "sha256-IOhAGrAiT2mnScNP7k7XK9CETUr6BjGdQVdEUvTYQT4=";

i think there has been some change where `hash` is preferred instead of using `sha` if possible.
i just figured, we can add it to the commit while you're at it.

although, I cannot find the RFC or the specific documentation that outlines this change but lately committers point out in their reviews to use `hash` instead of `sha` in my PRs
