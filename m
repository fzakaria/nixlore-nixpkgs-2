From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hwatch: init at 0.3.6
Date: Fri, 10 Jun 2022 17:31:57 +0000
Message-ID: <177188.rc894758818@nixpkgs.nixlore.dev>
In-Reply-To: <177188.rc894681245@nixpkgs.nixlore.dev>
References: <177188@nixpkgs.nixlore.dev> <177188.rc894681245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177188#discussion_r894758818
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hwatch/default.nix b/pkgs/tools/misc/hwatch/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "hwatch";
> +  version = "0.3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "blacknon";
> +    repo = pname;
> +    rev = "d86479f3b101be7c7b4ed0da3f008b5f2bf583fe";

Adjusted to "rev = version"
