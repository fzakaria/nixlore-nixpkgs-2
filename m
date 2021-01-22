From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parachute: init at 0.9.1
Date: Fri, 22 Jan 2021 03:23:10 +0000
Message-ID: <110430.rc562363840@nixpkgs.nixlore.dev>
In-Reply-To: <110430.rc562363014@nixpkgs.nixlore.dev>
References: <110430@nixpkgs.nixlore.dev> <110430.rc562363014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110430#discussion_r562363840
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/3rdparty/kwin/scripts/parachute.nix b/pkgs/desktops/plasma-5/3rdparty/kwin/scripts/parachute.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +mkDerivation rec {
> +  pname = "parachute";
> +  version = "0.9.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "tcorreabr";
> +    repo = "parachute";

Hmm, I matched the style of all of the other plugins in the directory. I can change it if necessary
