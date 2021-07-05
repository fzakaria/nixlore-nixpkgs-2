From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Mon, 05 Jul 2021 10:01:09 +0000
Message-ID: <119719.rc663804965@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc663455751@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc663455751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r663804965
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile-server/default.nix b/pkgs/servers/seafile-server/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "seafile-server";
> +  version = "8.0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "haiwen";
> +    repo = "seafile-server";
> +    rev = "v${version}-server";
> +    sha256 = "0yki9y5p33xbznjpawmsfm52qa8njlnzmnfqnfsk07iz53m58dyx";

Upstream actually [updated](https://github.com/haiwen/seafile-server/releases/tag/v8.0.5-server) the tag on June 17th :disappointed: 

This is not the first time it happens, so I wonder if we should use commit hashes instead of tags. What do you think?
