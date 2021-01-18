From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcitx5-mozc: init at 2.26.4220.102
Date: Mon, 18 Jan 2021 11:38:53 +0000
Message-ID: <109735.rc559505451@nixpkgs.nixlore.dev>
In-Reply-To: <109735.patch.596e02c65552@nixpkgs.nixlore.dev>
References: <109735@nixpkgs.nixlore.dev> <109735.patch.596e02c65552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109735#discussion_r559505451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
> @@ -0,0 +1,119 @@
> [...]
> +in clangStdenv.mkDerivation rec {
> +  name = "fcitx5-mozc-${version}";
> +  version = "2.26.4220.102";
> +
> +  src = fetchFromGitHub {
> +    owner = "fcitx";
> +    repo = "mozc";
> +    rev = "1882e33b61673b66d63277f82b4c80ae4e506c10";

Please fetch tags or change the version number to unstable-XXXX-XX-XX.
