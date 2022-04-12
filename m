From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] burpsuite-pro: init at 2022.3.4
Date: Tue, 12 Apr 2022 22:04:31 +0000
Message-ID: <168414.rc848908399@nixpkgs.nixlore.dev>
In-Reply-To: <168414.patch.9ac4b977ac94@nixpkgs.nixlore.dev>
References: <168414@nixpkgs.nixlore.dev> <168414.patch.9ac4b977ac94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168414#discussion_r848908399
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/burpsuite/community.nix b/pkgs/tools/networking/burpsuite/community.nix
> @@ -0,0 +1,49 @@
> +{ lib, stdenv, fetchurl, openjdk, runtimeShell, unzip, chromium }:

Need to follow commit format and rename the PR to something like `burpsuite-pro: init at 2022.3.4`, read [`CONTRIBUTING`](https://github.com/NixOS/nixpkgs/blob/866a9a0c5a4371d69c160e8cecbaeb0b44b0e645/CONTRIBUTING.md).
