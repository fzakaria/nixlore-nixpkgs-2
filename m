From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ast-grep: init at 0.5.2
Date: Sun, 14 May 2023 14:07:55 +0000
Message-ID: <231553.rc1193154249@nixpkgs.nixlore.dev>
In-Reply-To: <231553.patch.19d20612dca5@nixpkgs.nixlore.dev>
References: <231553@nixpkgs.nixlore.dev> <231553.patch.19d20612dca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231553#discussion_r1193154249
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ast-grep/default.nix b/pkgs/development/tools/misc/ast-grep/default.nix
> @@ -0,0 +1,27 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,

Isn't the nixpkgs style to have commas at the beginning?
