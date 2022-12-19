From: "Math-42" <Math-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-gtk-theme: init at unstable-2022-12-09
Date: Mon, 19 Dec 2022 23:56:50 +0000
Message-ID: <206936.rc1052739806@nixpkgs.nixlore.dev>
In-Reply-To: <206936.rc1052738506@nixpkgs.nixlore.dev>
References: <206936@nixpkgs.nixlore.dev> <206936.rc1052738506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206936#discussion_r1052739806
X-GitHub-Login: Math-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/gruvbox-gtk-theme/default.nix b/pkgs/data/themes/gruvbox-gtk-theme/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +stdenvNoCC.mkDerivation rec {
> +  pname = "gruvbox-gtk-theme";
> +  version = "unstable-2022-12-09";
> +
> +  src = fetchFromGitHub {
> +    owner = "Fausto-Korpsvart";
> +    repo = pname;

Ah yes, I thought that was the case, but I was recommended to switch to pname.
