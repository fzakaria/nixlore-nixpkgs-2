From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plantuml-c4: init at unstable-2022-08-21
Date: Fri, 23 Sep 2022 13:07:02 +0000
Message-ID: <192483.rc978632408@nixpkgs.nixlore.dev>
In-Reply-To: <192483.rc978294504@nixpkgs.nixlore.dev>
References: <192483@nixpkgs.nixlore.dev> <192483.rc978294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192483#discussion_r978632408
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/plantuml/plantuml-c4.nix b/pkgs/tools/misc/plantuml/plantuml-c4.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +let
> +
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "plantuml-c4";
> +  version = "2022.08.21";

Commit message still uses the non-date format.
