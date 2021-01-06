From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] germinal: init at 26
Date: Wed, 06 Jan 2021 15:42:16 +0000
Message-ID: <108589.rc552727381@nixpkgs.nixlore.dev>
In-Reply-To: <108589.rc552725004@nixpkgs.nixlore.dev>
References: <108589@nixpkgs.nixlore.dev> <108589.rc552725004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108589#discussion_r552727381
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/germinal/default.nix b/pkgs/applications/terminal-emulators/germinal/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "germinal";
> +  version = "26";
> +
> +  src = fetchFromGitHub {
> +    owner = "Keruspe";
> +    repo = "Germinal";
> +    rev = "v${version}";
> +    sha256 = "sha256-HUi+skF4bJj5CY2cNTOC4tl7jhvpXYKqBx2rqKzjlo0=";

Is this true? I've mostly just given up and started putting any type of hash (sha256: prefixed base32, non-prefixed base32, hex, these SRI hashes...) in any of sha256|hash depending on what time of day it is and how hungry I am...
