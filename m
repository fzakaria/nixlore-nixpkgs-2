From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmag: init at 19.12.3
Date: Sun, 19 Jul 2020 19:06:59 +0000
Message-ID: <89543.rc456943577@nixpkgs.nixlore.dev>
In-Reply-To: <89543.patch.1324be8220b4@nixpkgs.nixlore.dev>
References: <89543@nixpkgs.nixlore.dev> <89543.patch.1324be8220b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89543#discussion_r456943577
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kmag.nix b/pkgs/applications/kde/kmag.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +mkDerivation {
> +  name = "kmag";
> +  nativeBuildInputs = [ extra-cmake-modules ];
> +  buildInputs = [ kdoctools kxmlgui kio ];
> +  meta = {
> +    license = with lib.licenses; [ gpl2 ];
> +    maintainers = with lib.maintainers; [ ];

Please add yourself to `maintainers`.
