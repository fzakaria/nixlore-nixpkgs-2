From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmate-sh: init at 1.0.2
Date: Mon, 23 Jan 2023 22:14:11 +0000
Message-ID: <211819.rc1084626254@nixpkgs.nixlore.dev>
In-Reply-To: <211819.rc1083260883@nixpkgs.nixlore.dev>
References: <211819@nixpkgs.nixlore.dev> <211819.rc1083260883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211819#discussion_r1084626254
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rmate-sh/default.nix b/pkgs/tools/misc/rmate-sh/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "rmate";
> +  version = "1.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "aurora";
> +    repo = "rmate";
> +    rev = "refs/tags/v${version}";

Personal preference, I'd like to know if upstream decides to replace the tag with a branch.
