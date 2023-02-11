From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-your-shell: init at 1.0.1
Date: Sat, 11 Feb 2023 07:00:27 +0000
Message-ID: <215733.rc1103549452@nixpkgs.nixlore.dev>
In-Reply-To: <215733.rc1103437218@nixpkgs.nixlore.dev>
References: <215733@nixpkgs.nixlore.dev> <215733.rc1103437218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215733#discussion_r1103549452
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nix-your-shell/default.nix b/pkgs/shells/nix-your-shell/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  meta = {
> +    description = "A `nix` and `nix-shell` wrapper for shells other than `bash`";
> +    homepage = "https://github.com/MercuryTechnologies/nix-your-shell";
> +    license = [lib.licenses.mit];
> +    maintainers = [lib.maintainers._9999years];
> +  };
> +
> +  passthru.updateScript = ./update.sh;

I might try to improve on `nix-update-script`, though, because it would be nice for it to be able to handle this (typical and fairly minimal) `buildRustPackage` invocation.
