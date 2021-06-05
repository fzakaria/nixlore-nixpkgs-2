From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picotool: init at 1.0.1
Date: Sat, 05 Jun 2021 19:31:04 +0000
Message-ID: <125501.rc646027304@nixpkgs.nixlore.dev>
In-Reply-To: <125501.rc644842082@nixpkgs.nixlore.dev>
References: <125501@nixpkgs.nixlore.dev> <125501.rc644842082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125501#discussion_r646027304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/picotool/default.nix b/pkgs/development/tools/picotool/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "raspberrypi";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1k5j742sj91akdrgnd3wa5csqb638dgaz0c09zsr22fcqz0qhzig";
> +  };
> +
> +  pico-sdk = fetchFromGitHub {

You can cherry-pick the commit into this PR.
