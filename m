From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sun, 04 Jul 2021 20:12:34 +0000
Message-ID: <119719.rc663551071@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc663455751@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc663455751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r663551071
X-GitHub-Login: schmittlauch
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

Can confirm, @greizgh might just have forgotten to change the hash from a previous version, causing that to be silently picked from the store.
