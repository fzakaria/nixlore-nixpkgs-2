From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] organicmaps: init at 2021-05-15
Date: Sun, 16 May 2021 23:23:56 +0000
Message-ID: <123259.rc633153665@nixpkgs.nixlore.dev>
In-Reply-To: <123259.patch.a85f8336bbf7@nixpkgs.nixlore.dev>
References: <123259@nixpkgs.nixlore.dev> <123259.patch.a85f8336bbf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123259#discussion_r633153665
X-GitHub-Login: SuperSandro2000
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

All the 3party things should be devondered because upstream is most likely behind in security patches.
