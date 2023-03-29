From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concord: init at 2.2.0
Date: Wed, 29 Mar 2023 11:14:04 +0000
Message-ID: <223718.rc1151773830@nixpkgs.nixlore.dev>
In-Reply-To: <223718.patch.78065cd389e8@nixpkgs.nixlore.dev>
References: <223718@nixpkgs.nixlore.dev> <223718.patch.78065cd389e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223718#discussion_r1151773830
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/concord/default.nix b/pkgs/development/libraries/concord/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, pkgs }:

```suggestion
{ lib, stdenv, fetchFromGitHub, cmake, curl }:
```
