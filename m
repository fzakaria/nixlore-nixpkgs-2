From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaru-remix-theme: init at 40
Date: Sun, 23 May 2021 14:44:47 +0000
Message-ID: <122566.rc637557288@nixpkgs.nixlore.dev>
In-Reply-To: <122566.patch.37c63402f29f@nixpkgs.nixlore.dev>
References: <122566@nixpkgs.nixlore.dev> <122566.patch.37c63402f29f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122566#discussion_r637557288
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/yaru-remix/default.nix b/pkgs/data/themes/yaru-remix/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "yaru-remix";
> +  version = "40";
> +
> +  src = fetchFromGitHub {
> +    owner = "Muqtxdir";
> +    repo = pname;
> +    rev = "gnome-${version}";

This is the branch name, rather than the tag, so this is likely to shift over time. You probably want "v40" instead?
