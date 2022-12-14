From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Wed, 14 Dec 2022 05:41:13 +0000
Message-ID: <200977.rc1048035993@nixpkgs.nixlore.dev>
In-Reply-To: <200977.rc1029757708@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev> <200977.rc1029757708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#discussion_r1048035993
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu-rs/default.nix b/pkgs/applications/misc/dmenu-rs/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    owner = "Shizcow";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-WpDqBjIZ5ESnoRtWZmvm+gNTLKqxL4IibRVCj0yRIFM=";
> +  };
> +
> +  nativeBuildInputs = [
> +    clang

I've added it as a patch here, but also opened [this PR upstream](https://github.com/Shizcow/dmenu-rs/pull/44).
