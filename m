From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freeswitch: 1.10.3 -> 1.10.5
Date: Tue, 17 Nov 2020 09:01:26 +0000
Message-ID: <96987.rc524988040@nixpkgs.nixlore.dev>
In-Reply-To: <96987.patch.e184cede9210@nixpkgs.nixlore.dev>
References: <96987@nixpkgs.nixlore.dev> <96987.patch.e184cede9210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96987#discussion_r524988040
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spandsp/default.nix b/pkgs/development/libraries/spandsp/default.nix
> @@ -1,23 +1,24 @@
> [...]
>    pname = "spandsp";
> -  src=fetchurl {
> -    url = "https://www.soft-switch.org/downloads/spandsp/spandsp-${version}.tar.gz";
> -    sha256 = "0rclrkyspzk575v8fslzjpgp4y2s4x7xk3r55ycvpi4agv33l1fc";
> +  src = fetchFromGitHub {
> +    owner = "freeswitch";
> +    repo = pname;
> +    rev = "6ec23e5a7e411a22d59e5678d12c4d2942c4a4b6"; # upstream does not seem to believe in tags

Maybe add commit timestamp in the comments for easier later verification?
