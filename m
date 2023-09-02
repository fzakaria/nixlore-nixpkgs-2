From: "21eleven" <21eleven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azeret-mono: init at 1.0
Date: Sat, 02 Sep 2023 21:36:40 +0000
Message-ID: <250276.rc1313999626@nixpkgs.nixlore.dev>
In-Reply-To: <250276.rc1313964188@nixpkgs.nixlore.dev>
References: <250276@nixpkgs.nixlore.dev> <250276.rc1313964188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250276#discussion_r1313999626
X-GitHub-Login: 21eleven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/azeret-mono/default.nix b/pkgs/data/fonts/azeret-mono/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "azeret-mono";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "displaay";
> +    repo = "Azeret";
> +    rev = "3d45a6c3e094f08bfc70551b525bd2037cac51ba";
> +    sha256 = "WC5a2O+/hdX+lLz81obcmq64wYpX48ZxsYPEaZUbFaY=";

great point, will do
