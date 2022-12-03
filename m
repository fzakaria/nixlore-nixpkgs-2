From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-edit: init at unstable-2022-05-05
Date: Sat, 03 Dec 2022 04:53:12 +0000
Message-ID: <203920.rc1038712761@nixpkgs.nixlore.dev>
In-Reply-To: <203920.rc1038651333@nixpkgs.nixlore.dev>
References: <203920@nixpkgs.nixlore.dev> <203920.rc1038651333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203920#discussion_r1038712761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-edit/default.nix b/pkgs/shells/zsh/zsh-edit/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "marlonrichert";
> +    repo = "zsh-edit";
> +    rev = "4a8fa599792b6d52eadbb3921880a40872013d28";
> +    sha256 = "PI4nvzB/F0mHlc0UZJdD49vjzB6pXhhJYNTSmBhY8iU=";
> +  };
> +
> +  strictDeps = true;

no, strictDeps just makes sure that nativeBuildInputs and buildInputs do not mix. Here it should be irrelevant.
