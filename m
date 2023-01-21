From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmate-sh: init at 1.0.2
Date: Sat, 21 Jan 2023 08:13:56 +0000
Message-ID: <211819.rc1083260883@nixpkgs.nixlore.dev>
In-Reply-To: <211819.patch.5c01c6a97607@nixpkgs.nixlore.dev>
References: <211819@nixpkgs.nixlore.dev> <211819.patch.5c01c6a97607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211819#discussion_r1083260883
X-GitHub-Login: NickCao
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

Normally "v${version}" alone is fine.
