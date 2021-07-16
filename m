From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] userhosts: init at 1.0.0
Date: Fri, 16 Jul 2021 09:17:08 +0000
Message-ID: <130045.rc671097022@nixpkgs.nixlore.dev>
In-Reply-To: <130045.rc671086823@nixpkgs.nixlore.dev>
References: <130045@nixpkgs.nixlore.dev> <130045.rc671086823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130045#discussion_r671097022
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/userhosts/default.nix b/pkgs/tools/networking/userhosts/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "userhosts";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "bobvanderlinden";
> +    repo = "hosts";
> +    rev = "a91d2e93e8606073542a24f2dda6b9e62f2ad494";

Sorry for the inconvenience, I forgot to push. It's fixed now.
