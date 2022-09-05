From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bob: init at 0.5.3
Date: Mon, 05 Sep 2022 17:58:07 +0000
Message-ID: <189832.rc963076002@nixpkgs.nixlore.dev>
In-Reply-To: <189832.patch.16f6463c6c09@nixpkgs.nixlore.dev>
References: <189832@nixpkgs.nixlore.dev> <189832.patch.16f6463c6c09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189832#discussion_r963076002
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bob/default.nix b/pkgs/development/tools/build-managers/bob/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, buildGoModule, fetchFromGitHub, git }:

`git` is no more required.
