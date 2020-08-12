From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symbolator: init at 1.0.2
Date: Wed, 12 Aug 2020 07:21:07 +0000
Message-ID: <95022.rc469056085@nixpkgs.nixlore.dev>
In-Reply-To: <95022.patch.e63dc8ec07c8@nixpkgs.nixlore.dev>
References: <95022@nixpkgs.nixlore.dev> <95022.patch.e63dc8ec07c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95022#discussion_r469056085
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/symbolator/default.nix b/pkgs/tools/misc/symbolator/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, python27Packages }:
> +
> +python27Packages.buildPythonApplication rec {

Is it me or they do support Python 3? https://github.com/kevinpt/symbolator/blob/a9b24e4d6cf2a5369cd2a4a9604025f1c9e2ecdb/setup.py#L58
