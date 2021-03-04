From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyberpunk-neon: init at unstable-2021-02-02
Date: Thu, 04 Mar 2021 01:41:37 +0000
Message-ID: <114522.rc586958026@nixpkgs.nixlore.dev>
In-Reply-To: <114522.patch.9b5127408a01@nixpkgs.nixlore.dev>
References: <114522@nixpkgs.nixlore.dev> <114522.patch.9b5127408a01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114522#discussion_r586958026
X-GitHub-Login: SuperSandro2000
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

Releases got removed upstream. Can you fetch a commit instead and change the version number to unstable-XXXX-XX-XX?
