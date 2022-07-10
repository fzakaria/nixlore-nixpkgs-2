From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-public-api: init 0.12.2
Date: Sun, 10 Jul 2022 09:11:48 +0000
Message-ID: <180943.rc917365442@nixpkgs.nixlore.dev>
In-Reply-To: <180943.rc917365066@nixpkgs.nixlore.dev>
References: <180943@nixpkgs.nixlore.dev> <180943.rc917365066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180943#discussion_r917365442
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-public-api/default.nix b/pkgs/development/tools/rust/cargo-public-api/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildInputs = [ openssl ];
> +
> +  # Tests fail
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "List and diff the public API of Rust library crates between releases and commits. Detect breaking API changes and semver violations";
> +    homepage = "https://github.com/elic/cargo-public-api";

Thanks for catching that.

I guess this happened by fat-fingering something and because neovim currently has issues with visual artifacts, I missed the error. :cry:
