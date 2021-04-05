From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ETH2 Validator node support
Date: Mon, 05 Apr 2021 08:29:41 +0000
Message-ID: <106063.rc606981988@nixpkgs.nixlore.dev>
In-Reply-To: <106063.rc606921307@nixpkgs.nixlore.dev>
References: <106063@nixpkgs.nixlore.dev> <106063.rc606921307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106063#discussion_r606981988
X-GitHub-Login: bachp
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

I tried this with https://github.com/NixOS/nixpkgs/pull/106063/files#diff-d8165e975d221069554707389b93737b9aa76e9a4ac2b62e7f466bb8d3494bd5 but I need to find a better solution that I can submit upstream.

Leaving the dotGit doesn't even work for some reason. I will remove it in the next iteration.
