From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tex-match: init at 1.2.0
Date: Thu, 25 Mar 2021 20:39:48 +0000
Message-ID: <117545.rc601823811@nixpkgs.nixlore.dev>
In-Reply-To: <117545.patch.9063f676b790@nixpkgs.nixlore.dev>
References: <117545@nixpkgs.nixlore.dev> <117545.patch.9063f676b790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117545#discussion_r601823811
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/tex-match/default.nix b/pkgs/tools/typesetting/tex/tex-match/default.nix
> @@ -0,0 +1,28 @@
> +{ rustPlatform, fetchFromGitHub, gtk3, pkg-config, glib, lib }:
> +
> +rustPlatform.buildRustPackage {
> +    pname = "tex-match";

Please keep the same formatting in this file as well (2 spaces indentation).
