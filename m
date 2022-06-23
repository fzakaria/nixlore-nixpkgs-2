From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixel: init at 4.1.0
Date: Thu, 23 Jun 2022 21:58:27 +0000
Message-ID: <167246.rc905502571@nixpkgs.nixlore.dev>
In-Reply-To: <167246.rc905484692@nixpkgs.nixlore.dev>
References: <167246@nixpkgs.nixlore.dev> <167246.rc905484692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167246#discussion_r905502571
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixel/default.nix b/pkgs/tools/nix/nixel/default.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, testVersion

@Lassulus Good catch. This PR was open for a long time, and `testVersion` was moved into `testers.testVersion`. I rebased and updated the PR, it works now. Thank you
