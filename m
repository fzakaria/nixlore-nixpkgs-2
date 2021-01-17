From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-readme: init at 3.2.0
Date: Sun, 17 Jan 2021 08:11:47 +0000
Message-ID: <109591.rc559095054@nixpkgs.nixlore.dev>
In-Reply-To: <109591.patch.75658b374b81@nixpkgs.nixlore.dev>
References: <109591@nixpkgs.nixlore.dev> <109591.patch.75658b374b81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109591#discussion_r559095054
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-readme/default.nix b/pkgs/development/tools/rust/cargo-readme/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "cargo-readme";
> +  version = "3.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "livioribeiro";
> +    repo = pname;
> +    rev = "cf66017c0120ae198210ebaf58a0be6a78372974";

Upstream tagged the releases till 3.1.2. Looks like that it was not done for 3.2.0.

Could you please poke upstream to do it?
