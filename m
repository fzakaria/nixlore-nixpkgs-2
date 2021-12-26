From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrent7z: init at 1.3
Date: Sun, 26 Dec 2021 17:48:16 +0000
Message-ID: <152228.rc775269014@nixpkgs.nixlore.dev>
In-Reply-To: <152228.patch.c033826f3960@nixpkgs.nixlore.dev>
References: <152228@nixpkgs.nixlore.dev> <152228.patch.c033826f3960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152228#discussion_r775269014
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/torrent7z/default.nix b/pkgs/tools/archivers/torrent7z/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "torrent7z";
> +  version = "1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "BubblesInTheTub";
> +    repo = pname;
> +    rev = "c982324b0af6094e7e28b106f50cb8bbec70d227";

Why are we not using the git tag?
