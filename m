From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hred: init at 1.5.0
Date: Sat, 14 Jan 2023 21:47:13 +0000
Message-ID: <210332.rc1070428610@nixpkgs.nixlore.dev>
In-Reply-To: <210332.patch.1927efc49b97@nixpkgs.nixlore.dev>
References: <210332@nixpkgs.nixlore.dev> <210332.patch.1927efc49b97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210332#discussion_r1070428610
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hred/default.nix b/pkgs/development/tools/hred/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "danburzo";
> +    repo = "hred";
> +    rev = "v${version}";
> +    hash = "sha256-rnobJG9Z1lXEeFm+c0f9OsbiTzxeP3+zut5LYpGzWfc=";
> +  };
> +
> +  npmDepsHash = "sha256-POxlGWK0TJMwNWDpiK5+OXLGtAx4lFJO3imoe/h+7Sc=";

This is what r-ryantm does not support yet.
