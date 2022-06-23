From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixel: init at 4.1.0
Date: Thu, 23 Jun 2022 21:27:25 +0000
Message-ID: <167246.rc905484692@nixpkgs.nixlore.dev>
In-Reply-To: <167246.patch.6ec6afde81a1@nixpkgs.nixlore.dev>
References: <167246@nixpkgs.nixlore.dev> <167246.patch.6ec6afde81a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167246#discussion_r905484692
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixel/default.nix b/pkgs/tools/nix/nixel/default.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, testVersion

nix-review complains about: `Function called without required argument "testVersion"`
