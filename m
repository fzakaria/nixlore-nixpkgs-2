From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: init at 0.101
Date: Fri, 26 Feb 2021 17:20:49 +0000
Message-ID: <114285.rc583795134@nixpkgs.nixlore.dev>
In-Reply-To: <114285.rc582780056@nixpkgs.nixlore.dev>
References: <114285@nixpkgs.nixlore.dev> <114285.rc582780056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114285#discussion_r583795134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/netplan/default.nix b/pkgs/tools/admin/netplan/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  version = "0.101";
> +
> +  src = fetchFromGitHub {
> +    owner = "CanonicalLtd";
> +    repo = "netplan";
> +    rev = version;
> +    sha256 = "bCK7J2pCQUwjZu8c1n6jhF6T/gvUGwydqAXpxUMLgMc=";
> +    fetchSubmodules = true;

Please create an upstream issue about this instead of telling me.
