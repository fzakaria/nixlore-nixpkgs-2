From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 12:44:13 +0000
Message-ID: <216245.rc2686263044@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc2681315677@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc2681315677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2686263044
X-GitHub-Login: doronbehar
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

When I wrote "Could you explain in a comment", I meant to write in the _Nix code_ a comment, and linking in the comment to this PR comment would be great.
