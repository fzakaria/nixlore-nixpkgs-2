From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] methane: init at 2.0.1
Date: Sat, 03 Apr 2021 03:06:26 +0000
Message-ID: <118377.rc606608076@nixpkgs.nixlore.dev>
In-Reply-To: <118377.patch.3c2a675b05a0@nixpkgs.nixlore.dev>
References: <118377@nixpkgs.nixlore.dev> <118377.patch.3c2a675b05a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118377#discussion_r606608076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/methane/default.nix b/pkgs/games/methane/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, alsaLib
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "super-methane-brothers";
> +  version = "2.0.1";
> +
> +  src = fetchgit {

Please use fetchFromGitHub.
