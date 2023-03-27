From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanovna-saver: 0.5.4 -> 0.6.0
Date: Mon, 27 Mar 2023 10:05:55 +0000
Message-ID: <223068.rc1149087330@nixpkgs.nixlore.dev>
In-Reply-To: <223068.patch.2cfc128ca307@nixpkgs.nixlore.dev>
References: <223068@nixpkgs.nixlore.dev> <223068.patch.2cfc128ca307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223068#discussion_r1149087330
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nanovna-saver/default.nix b/pkgs/applications/science/electronics/nanovna-saver/default.nix
> @@ -1,41 +1,38 @@
> [...]
> +  python311,
>    fetchFromGitHub,
>    fetchpatch,
> -  wrapQtAppsHook,
> +  qt6,
>  }:
> -python3.pkgs.buildPythonApplication rec {
> +python311.pkgs.buildPythonApplication rec {

Any specific reason for pinning to `python311`?
