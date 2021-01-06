From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] germinal: init at 26
Date: Wed, 06 Jan 2021 15:39:37 +0000
Message-ID: <108589.rc552725004@nixpkgs.nixlore.dev>
In-Reply-To: <108589.patch.ffe372b35699@nixpkgs.nixlore.dev>
References: <108589@nixpkgs.nixlore.dev> <108589.patch.ffe372b35699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108589#discussion_r552725004
X-GitHub-Login: andir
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

IIRC we are trying to not use the `sha-…` type of hashes in nixpkgs. At least not when assigning to the `sha256` attribute.
