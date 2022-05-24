From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: init at 0.1.0
Date: Tue, 24 May 2022 09:30:47 +0000
Message-ID: <173782.rc880280972@nixpkgs.nixlore.dev>
In-Reply-To: <173782.rc880241777@nixpkgs.nixlore.dev>
References: <173782@nixpkgs.nixlore.dev> <173782.rc880241777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173782#discussion_r880280972
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    owner = "jwestman";
> +    repo = pname;
> +    rev = "06278a64248cec92bb95a958eadfba453943c061";
> +    sha256 = "sha256-ukvqWvYl4NohKEm6W50eRZ9fmKD4vhH0yzgrCf5HVts=";
> +  };
> +
> +  # Requires pythonfuzz, which I've found difficult to package
> +  doCheck = false;

I am not sure this is necessary though. If the only use is the application itself the way it currently is fine.
