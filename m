From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gallia: init at 1.0.3
Date: Wed, 21 Sep 2022 07:24:28 +0000
Message-ID: <191802.rc976136990@nixpkgs.nixlore.dev>
In-Reply-To: <191802.rc973734215@nixpkgs.nixlore.dev>
References: <191802@nixpkgs.nixlore.dev> <191802.rc973734215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191802#discussion_r976136990
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gallia/default.nix b/pkgs/tools/security/gallia/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pname = "gallia";
> +  version = "1.0.3";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "Fraunhofer-AISEC";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";

r-ryantm would modify it with the first update.
