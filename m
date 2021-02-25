From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: init at 0.101
Date: Thu, 25 Feb 2021 19:41:55 +0000
Message-ID: <114285.rc583114610@nixpkgs.nixlore.dev>
In-Reply-To: <114285.rc582780056@nixpkgs.nixlore.dev>
References: <114285@nixpkgs.nixlore.dev> <114285.rc582780056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114285#discussion_r583114610
X-GitHub-Login: mkg20001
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

this is from `nix-prefetch-github CannonicalLtd netplan --nix` - this should not have it set to true either then, it gets copypasted from there a lot
