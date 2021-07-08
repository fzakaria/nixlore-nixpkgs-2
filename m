From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lighthouse: initial lighthouse ethereum service
Date: Thu, 08 Jul 2021 00:40:31 +0000
Message-ID: <128984.rc665791959@nixpkgs.nixlore.dev>
In-Reply-To: <128984.rc663033922@nixpkgs.nixlore.dev>
References: <128984@nixpkgs.nixlore.dev> <128984.rc663033922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128984#discussion_r665791959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  };
> +in
> +rustPlatform.buildRustPackage rec {
> +  pname = "lighthouse";
> +  version = "1.4.0";
> +
> +  src = fetchgit {
> +    url = "https://github.com/sigp/lighthouse.git";

fetchFromGitHub also support leaveDotGit.
