From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Wed, 15 Dec 2021 16:19:23 +0000
Message-ID: <150548.rc769781718@nixpkgs.nixlore.dev>
In-Reply-To: <150548.patch.9972c89fd04d@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev> <150548.patch.9972c89fd04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#discussion_r769781718
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
> @@ -0,0 +1,66 @@
> +{
> +  lib, stdenv, fetchFromGitLab,

Oh right, I believe the nixpkgs policy is to write the parameters one per line. Helps keep diffs a bit cleaner when adding / removing stuff in the future.
