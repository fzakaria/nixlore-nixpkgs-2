From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] find-cursor: init at 1.6
Date: Thu, 08 Oct 2020 16:06:29 +0000
Message-ID: <100002.rc501839340@nixpkgs.nixlore.dev>
In-Reply-To: <100002.rc501803290@nixpkgs.nixlore.dev>
References: <100002@nixpkgs.nixlore.dev> <100002.rc501803290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100002#discussion_r501839340
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/find-cursor/default.nix b/pkgs/tools/X11/find-cursor/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation {
> +  version = "1.6";
> +  pname = "find-cursor";
> +
> +  src = fetchFromGitHub {
> +    owner = "arp242";
> +    repo = "find-cursor";
> +    rev = "45e937a7a334373ee26b6e33341dfb79561d2767";

Thanks for kindly remind this
