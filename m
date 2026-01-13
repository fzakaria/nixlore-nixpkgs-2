From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 12:04:14 +0000
Message-ID: <216245.rc2686123649@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc2681315677@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc2681315677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2686123649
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

There is [no tag for the 3.0.0 release](https://github.com/boltgolt/howdy/tags), but the latest commit on master is a merge of the [Release 3.0.0 PR](https://github.com/boltgolt/howdy/pull/1023).
