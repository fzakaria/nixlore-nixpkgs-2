From: "t-spr" <t-spr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libcs50: init at 11.0.2
Date: Thu, 01 Jun 2023 16:01:28 +0000
Message-ID: <234804.rc1213375774@nixpkgs.nixlore.dev>
In-Reply-To: <234804.rc1213356583@nixpkgs.nixlore.dev>
References: <234804@nixpkgs.nixlore.dev> <234804.rc1213356583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234804#discussion_r1213375774
X-GitHub-Login: t-spr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcs50/default.nix b/pkgs/development/libraries/libcs50/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libcs50";
> +  version = "11.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "cs50";
> +    repo = "libcs50";
> +    rev = "refs/tags/v${finalAttrs.version}";

Thanks, I wasn't sure about that one but it seemed to be building. Changed to your suggestion.
