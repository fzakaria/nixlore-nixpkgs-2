From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] organicmaps: init at 2021-05-15
Date: Mon, 17 May 2021 13:21:57 +0000
Message-ID: <123259.rc633524518@nixpkgs.nixlore.dev>
In-Reply-To: <123259.rc633153665@nixpkgs.nixlore.dev>
References: <123259@nixpkgs.nixlore.dev> <123259.rc633153665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123259#discussion_r633524518
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/organicmaps/default.nix b/pkgs/applications/misc/organicmaps/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  version = "2021-05-15";
> +
> +  src = fetchFromGitHub {
> +    owner = "organicmaps";
> +    repo = "organicmaps";
> +    rev = version;
> +    sha256 = "sha256-g5AV72JZjgcWKTBkve1dAi9W9ocdeWAROy+HCrsILLE=";
> +    fetchSubmodules = true;

[No patches from other distros, unfortunately :-/](https://repology.org/projects/?search=organicmaps). I'll ask the other people in https://github.com/organicmaps/organicmaps/issues/395 if anyone can help, and otherwise I'll postpone this until I have time to learn how to patch their cmake scripts (contributions welcome btw).
