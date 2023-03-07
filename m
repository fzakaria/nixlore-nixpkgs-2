From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decker: init at 1.31
Date: Tue, 07 Mar 2023 09:10:43 +0000
Message-ID: <206472.rc1127560362@nixpkgs.nixlore.dev>
In-Reply-To: <206472.rc1125619846@nixpkgs.nixlore.dev>
References: <206472@nixpkgs.nixlore.dev> <206472.rc1125619846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206472#discussion_r1127560362
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/decker/default.nix b/pkgs/applications/misc/decker/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  pname = "decker";
> +  version = "1.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "JohnEarnest";
> +    repo = "Decker";
> +    rev = "v${version}";
> +    sha256 = "sha256-oT/at3hcLq+W80ogPfCU/f1OCSnboAt4xl7QNDpwu6Y=";

Done. Updated it to v1.12.
