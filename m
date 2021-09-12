From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stuntman: init at 1.2.16
Date: Sun, 12 Sep 2021 13:21:01 +0000
Message-ID: <137449.rc706837297@nixpkgs.nixlore.dev>
In-Reply-To: <137449.patch.1d8bdf5389d4@nixpkgs.nixlore.dev>
References: <137449@nixpkgs.nixlore.dev> <137449.patch.1d8bdf5389d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137449#discussion_r706837297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/stuntman/default.nix b/pkgs/tools/networking/stuntman/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "stuntman";
> +  version = "1.2.16";
> +
> +  src = fetchFromGitHub {
> +    owner = "jselbie";
> +    repo = "stunserver";
> +    rev = "cfadf9c3836d5ae63a682913de24ba085df924f3";

https://github.com/jselbie/stunserver/issues/42
