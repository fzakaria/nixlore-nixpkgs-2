From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxen: init at 9.1.3
Date: Thu, 08 Jul 2021 00:20:02 +0000
Message-ID: <129573.rc665785661@nixpkgs.nixlore.dev>
In-Reply-To: <129573.patch.e88e934dbbdd@nixpkgs.nixlore.dev>
References: <129573@nixpkgs.nixlore.dev> <129573.patch.e88e934dbbdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129573#discussion_r665785661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/oxen/default.nix b/pkgs/applications/blockchains/oxen/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    repo = "oxen-core";
> +    rev = "v${version}";
> +    sha256 = "11g3wqn0syk47yfcsdql5737kpad8skwdxhifn2yaz9zy8n3xqqb";
> +    fetchSubmodules = true;
> +  };
> +
> +  # Required for static linking, the only supported install path
> +  lbzmqsrc = fetchurl {

Maybe we should move this to an extra package that it receives update etc.
