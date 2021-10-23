From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quickemu: Init at 2.2.6
Date: Sat, 23 Oct 2021 00:07:54 +0000
Message-ID: <142371.rc734896583@nixpkgs.nixlore.dev>
In-Reply-To: <142371.rc733245499@nixpkgs.nixlore.dev>
References: <142371@nixpkgs.nixlore.dev> <142371.rc733245499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142371#discussion_r734896583
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "wimpysworld";
> +    repo = "quickemu";
> +    rev = "${version}";
> +    sha256 = "sha256-aAu3BrGcz3FyLLlt4f87EeAbmZ3W20p/oSn5syHdvbM=";
> +  };
> +  installPhase = ''
> +    install -Dm755 -t "$out/bin" quickemu quickget macrecovery

This isn't fixed yet.
