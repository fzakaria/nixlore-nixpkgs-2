From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vsketch: init at 1.0.0-alpha.0
Date: Sat, 06 Aug 2022 00:34:37 +0000
Message-ID: <178901.rc939457292@nixpkgs.nixlore.dev>
In-Reply-To: <178901.patch.dbb8d3abf36a@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev> <178901.patch.dbb8d3abf36a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901#discussion_r939457292
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pnoise/default.nix b/pkgs/development/python-modules/pnoise/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "plottertools";
> +    repo = "pnoise";
> +    rev = version;
> +    sha256 = "sha256-JwWzLvgCNSLRs/ToZNFH6fN6VLEsQTmsgxxkugwjA9k=";
> +  };
> +
> +  pname = "pnoise";

Could you move this to above `version`? Please do so for all the packages.
