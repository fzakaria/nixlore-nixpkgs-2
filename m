From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Octoprint: flask limiter fix
Date: Sun, 29 Jan 2023 04:23:56 +0000
Message-ID: <213145.rc1089863920@nixpkgs.nixlore.dev>
In-Reply-To: <213145.rc1089834473@nixpkgs.nixlore.dev>
References: <213145@nixpkgs.nixlore.dev> <213145.rc1089834473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213145#discussion_r1089863920
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -14,6 +14,20 @@ let
> [...]
> +              version = "2.6.2";
> +              src = fetchFromGitHub {
> +                owner = "alisaifee";
> +                repo = "flask-limiter";
> +                rev = version;
> +                sha256 = "sha256-eWOdJ7m3cY08ASN/X+7ILJK99iLJJwCY8294fwJiDew=";
> +              };
> +              doCheck = false;

The shouldn't be disabled. I must have overlooked that line.
