From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxx-rs: init at 1.0.72
Date: Thu, 21 Jul 2022 15:21:48 +0000
Message-ID: <181339.rc926817103@nixpkgs.nixlore.dev>
In-Reply-To: <181339.patch.34e761962bae@nixpkgs.nixlore.dev>
References: <181339@nixpkgs.nixlore.dev> <181339.patch.34e761962bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181339#discussion_r926817103
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cxx-rs/default.nix b/pkgs/development/libraries/cxx-rs/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "dtolnay";
> +    repo = "cxx";
> +    rev = version;
> +    sha256 = "sha256-+OumeLSgz8kLQKhEc3icCk1q+X+S7Xt+XtAlkx8iguU=";
> +  };
> +
> +  cargoPatches = [

If you're doing this, might as well just put the Cargo.lock in-tree and remove cargoSha256.
