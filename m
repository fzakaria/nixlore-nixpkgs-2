From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 12:37:19 +0000
Message-ID: <216245.rc2686237674@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc2681315677@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc2681315677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2686237674
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howdy/package.nix b/pkgs/by-name/ho/howdy/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "howdy";
> +  version = "3.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "boltgolt";
> +    repo = "howdy";
> +    rev = "d3ab99382f88f043d15f15c1450ab69433892a1c";

Someone already asked 5 days ago https://github.com/boltgolt/howdy/pull/1023#issuecomment-3722339500.
