From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LottieConverter: init at r0.1.1 & rlottie: init at v0.1
Date: Mon, 10 Aug 2020 10:53:26 +0000
Message-ID: <94197.rc467825577@nixpkgs.nixlore.dev>
In-Reply-To: <94197.patch.2053fb35a2ab@nixpkgs.nixlore.dev>
References: <94197@nixpkgs.nixlore.dev> <94197.patch.2053fb35a2ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94197#discussion_r467825577
X-GitHub-Login: jtojnar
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

Hash should use SRI-style value (base64-encoded hash separated by dash from method). I am surprised this even works.
