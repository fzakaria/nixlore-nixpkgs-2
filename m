From: "shayne" <shayne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gokrazy: init at unstable-2023-08-12
Date: Sat, 26 Aug 2023 00:22:07 +0000
Message-ID: <251277.rc1306241155@nixpkgs.nixlore.dev>
In-Reply-To: <251277.rc1305340001@nixpkgs.nixlore.dev>
References: <251277@nixpkgs.nixlore.dev> <251277.rc1305340001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251277#discussion_r1306241155
X-GitHub-Login: shayne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/gok/default.nix b/pkgs/development/misc/gok/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "gok";
> +  version = "unstable-2023-08-12";
> +
> +  src = fetchFromGitHub {
> +    owner = "gokrazy";
> +    repo = "tools";
> +    rev = "23cde3b0d858497a63c21e93ad30859bf197995f";
> +    sha256 = "sha256-oqtkC04TaOkcXkGAZzATCBA0XnFsx7bSGP9ODyhgAxQ=";

Done.
