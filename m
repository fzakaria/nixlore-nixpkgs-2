From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxen: init at 9.1.3
Date: Fri, 09 Jul 2021 22:58:20 +0000
Message-ID: <129573.rc667246700@nixpkgs.nixlore.dev>
In-Reply-To: <129573.rc665785782@nixpkgs.nixlore.dev>
References: <129573@nixpkgs.nixlore.dev> <129573.rc665785782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129573#discussion_r667246700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/oxen/default.nix b/pkgs/applications/blockchains/oxen/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  version = "9.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "oxen-io";
> +    repo = "oxen-core";
> +    rev = "v${version}";
> +    sha256 = "11g3wqn0syk47yfcsdql5737kpad8skwdxhifn2yaz9zy8n3xqqb";
> +    fetchSubmodules = true;

Hmmm, well, not great but nothing we can change.
