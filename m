From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crate2nix: init at 0.8.0
Date: Tue, 17 Nov 2020 16:14:19 +0000
Message-ID: <104027.rc525289192@nixpkgs.nixlore.dev>
In-Reply-To: <104027.rc524986751@nixpkgs.nixlore.dev>
References: <104027@nixpkgs.nixlore.dev> <104027.rc524986751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104027#discussion_r525289192
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/crate2nix/default.nix b/pkgs/development/tools/rust/crate2nix/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "crate2nix";
> +  version = "0.8.0";
> +
> +  src = fetchFromGitHub
> +    {

Thanks, but I undid this change because I use `nixpkgs-fmt` (with an autoformat hook in all my editors), which really doesn't like that.
