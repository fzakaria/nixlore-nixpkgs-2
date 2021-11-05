From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picom-next: init at unstable-2021-10-31
Date: Fri, 05 Nov 2021 03:38:00 +0000
Message-ID: <144696.rc743370802@nixpkgs.nixlore.dev>
In-Reply-To: <144696.patch.a3aaebc3006d@nixpkgs.nixlore.dev>
References: <144696@nixpkgs.nixlore.dev> <144696.patch.a3aaebc3006d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144696#discussion_r743370802
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/picom/picom-next.nix b/pkgs/applications/window-managers/picom/picom-next.nix
> @@ -0,0 +1,13 @@
> [...]
> +
> +picom.overrideAttrs (oldAttrs: rec {
> +  pname = "picom-next";
> +  version = "unstable-2021-10-31";
> +  src = fetchFromGitHub {
> +    owner = "yshui";
> +    repo = "picom";
> +    rev = "fade045eadf171d2c732820d6ebde7d1943a1397";

Checks: https://github.com/yshui/picom/commit/fade045eadf171d2c732820d6ebde7d1943a1397
