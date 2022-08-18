From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4c: init at 1.2.2.1
Date: Thu, 18 Aug 2022 21:19:53 +0000
Message-ID: <167999.rc949611626@nixpkgs.nixlore.dev>
In-Reply-To: <167999.rc949419330@nixpkgs.nixlore.dev>
References: <167999@nixpkgs.nixlore.dev> <167999.rc949419330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167999#discussion_r949611626
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/p4c/default.nix b/pkgs/development/compilers/p4c/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  version = "v1.2.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "p4lang";
> +    repo = "p4c";
> +    rev = version;
> +    sha256 = "sha256-XIZ7Cm5zfr5XA+s0aSG1WwWHCPjAYv/YoBWTRaXi9rQ=";
> +    fetchSubmodules = true;

Hm, alright, but, what is the objective here?
