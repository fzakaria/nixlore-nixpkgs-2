From: "rpgwaiter" <rpgwaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyberpunk-neon: init at unstable-2021-02-02
Date: Sun, 07 Mar 2021 01:02:57 +0000
Message-ID: <114522.rc588953491@nixpkgs.nixlore.dev>
In-Reply-To: <114522.rc586958026@nixpkgs.nixlore.dev>
References: <114522@nixpkgs.nixlore.dev> <114522.rc586958026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114522#discussion_r588953491
X-GitHub-Login: rpgwaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/cyberpunk-neon/default.nix b/pkgs/data/themes/cyberpunk-neon/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "cyberpunk-neon";
> +  version = "2021-02-02";
> +
> +  src = fetchFromGitHub {
> +    owner = "Roboron3042";
> +    repo = "Cyberpunk-Neon";
> +    rev = version;

Done, thanks.
