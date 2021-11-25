From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nux: init at 0.1.4
Date: Thu, 25 Nov 2021 20:49:38 +0000
Message-ID: <147021.rc757121891@nixpkgs.nixlore.dev>
In-Reply-To: <147021.patch.c9a4c5e03289@nixpkgs.nixlore.dev>
References: <147021@nixpkgs.nixlore.dev> <147021.patch.c9a4c5e03289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147021#discussion_r757121891
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nux/default.nix b/pkgs/tools/misc/nux/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "nux";
> +  version = "0.1.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "NuxPackage";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-LgA/Jnhcf063JbfG2gXXOq/r+gndxiarj3UazI7EmLs=";

one of the sha's is wrong.
