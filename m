From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ps-rs: 6.5.0 -> 6.6.0
Date: Fri, 24 Mar 2023 04:00:44 +0000
Message-ID: <222556.rc1147094976@nixpkgs.nixlore.dev>
In-Reply-To: <222556.rc1145692485@nixpkgs.nixlore.dev>
References: <222556@nixpkgs.nixlore.dev> <222556.rc1145692485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222556#discussion_r1147094976
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-ps-rs/default.nix b/pkgs/development/tools/git-ps-rs/default.nix
> @@ -21,7 +21,7 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-4wSm3H+98ZJZ+fZdLYshPKafRkPq98Pv3Lwh9o0be6U=";

That's how fixed output derivations work, if you already have the store path of given hash in your store, no build is ever attempted.
