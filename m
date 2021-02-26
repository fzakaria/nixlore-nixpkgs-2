From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: init at 0.101
Date: Fri, 26 Feb 2021 17:20:25 +0000
Message-ID: <114285.rc583794913@nixpkgs.nixlore.dev>
In-Reply-To: <114285.patch.a3666f508f17@nixpkgs.nixlore.dev>
References: <114285@nixpkgs.nixlore.dev> <114285.patch.a3666f508f17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114285#discussion_r583794913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/netplan/default.nix b/pkgs/tools/admin/netplan/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  version = "0.101";
> +
> +  src = fetchFromGitHub {
> +    owner = "CanonicalLtd";
> +    repo = "netplan";
> +    rev = version;
> +    hash = "sha256-bCK7J2pCQUwjZu8c1n6jhF6T/gvUGwydqAXpxUMLgMc=";
> +    fetchSubmodules = false;

Settings this to false is not required and should be removed.
