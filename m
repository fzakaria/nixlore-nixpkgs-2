From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonup-qt: init at 2.7.4
Date: Sun, 06 Nov 2022 01:02:16 +0000
Message-ID: <199294.rc1014751834@nixpkgs.nixlore.dev>
In-Reply-To: <199294.rc1014726498@nixpkgs.nixlore.dev>
References: <199294@nixpkgs.nixlore.dev> <199294.rc1014726498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199294#discussion_r1014751834
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/protonup-qt/default.nix b/pkgs/applications/misc/protonup-qt/default.nix
> @@ -0,0 +1,32 @@
> +{ appimageTools, fetchurl, lib }:
> +let
> +  pname = "protonup-qt-bin";
> +  name = "protonup-qt";

No, this is unfortunately how appImage tooling works in Nixpkgs. We ought to change that but this PR isn't the place to do so.
