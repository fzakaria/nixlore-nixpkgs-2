From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: init at 0.1.0
Date: Tue, 24 May 2022 08:58:39 +0000
Message-ID: <173782.rc880247815@nixpkgs.nixlore.dev>
In-Reply-To: <173782.patch.7d4af5de4090@nixpkgs.nixlore.dev>
References: <173782@nixpkgs.nixlore.dev> <173782.patch.7d4af5de4090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173782#discussion_r880247815
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  # Requires pythonfuzz, which I've found difficult to package
> +  doCheck = false;
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    python3Packages.wrapPython

I think we prefer `python3.pkgs` nowadays.
