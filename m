From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: init at 1.12.2
Date: Wed, 02 Aug 2023 17:23:35 +0000
Message-ID: <241997.rc1282214148@nixpkgs.nixlore.dev>
In-Reply-To: <241997.patch.59e85cb8abd3@nixpkgs.nixlore.dev>
References: <241997@nixpkgs.nixlore.dev> <241997.patch.59e85cb8abd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241997#discussion_r1282214148
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "fastfetch";
> +  version = "1.12.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "fastfetch-cli";
> +    repo = finalAttrs.pname;

apparently we want to use a string literal here instead of the finalAttrs.pname
