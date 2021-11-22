From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlclient: init at 4.12.0
Date: Mon, 22 Nov 2021 17:52:29 +0000
Message-ID: <106052.rc754510632@nixpkgs.nixlore.dev>
In-Reply-To: <106052.rc589094239@nixpkgs.nixlore.dev>
References: <106052@nixpkgs.nixlore.dev> <106052.rc589094239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106052#discussion_r754510632
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/tlclient/default.nix b/pkgs/applications/networking/remote/tlclient/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    url = "https://aur.archlinux.org/cgit/aur.git/plain/tlclient.png?h=tlclient&id=fd126edd54a012caa8c9ce47ab8d7fb25e982e74";
> +    sha256 = "12i0wc4a8r69kwcdj0kjidwvmwhpb8jcwsqxw9dl5vm1gdqxyz5v";
> +    name = "tlclient-png";
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  pname = "tlclient";
> +  version = "4.12.0-6517";

Fixed, it's now 4.13.0
