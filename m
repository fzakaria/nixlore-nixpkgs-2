From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] germinal: init at 26
Date: Wed, 06 Jan 2021 16:02:59 +0000
Message-ID: <108589.rc552745325@nixpkgs.nixlore.dev>
In-Reply-To: <108589.rc552725004@nixpkgs.nixlore.dev>
References: <108589@nixpkgs.nixlore.dev> <108589.rc552725004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108589#discussion_r552745325
X-GitHub-Login: AndersonTorres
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

@andir I am using the nix command, and it throws out hashes in SRI format now.
