From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ETH2 Validator node support
Date: Mon, 05 Apr 2021 05:09:43 +0000
Message-ID: <106063.rc606921307@nixpkgs.nixlore.dev>
In-Reply-To: <106063.patch.9fda45589735@nixpkgs.nixlore.dev>
References: <106063@nixpkgs.nixlore.dev> <106063.patch.9fda45589735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106063#discussion_r606921307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  pname = "lighthouse";
> +  version = "1.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "sigp";
> +    repo = "lighthouse";
> +    rev = "v${version}";
> +    leaveDotGit = true; # Needed to get the proper version

Can we inject the version easily? Leaving dotGit is kind of a last resort.
