From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LottieConverter: init at r0.1.1 & rlottie: init at v0.1
Date: Mon, 10 Aug 2020 11:25:26 +0000
Message-ID: <94197.rc467840005@nixpkgs.nixlore.dev>
In-Reply-To: <94197.rc467825577@nixpkgs.nixlore.dev>
References: <94197@nixpkgs.nixlore.dev> <94197.rc467825577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94197#discussion_r467840005
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rlottie/default.nix b/pkgs/development/libraries/rlottie/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "rlottie";
> +  version = "0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Samsung";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256:0fsh3imrl7di9076al1r43crw52q6ryrw642wgdv9rk0fmk3997h";

Replaced both occurrences.
