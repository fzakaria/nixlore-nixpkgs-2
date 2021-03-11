From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] treewide (darwin): fix or enable darwin build for many packages (5)
Date: Thu, 11 Mar 2021 20:13:26 +0000
Message-ID: <115974.rc592689664@nixpkgs.nixlore.dev>
In-Reply-To: <115974.patch.d97968e29f1e@nixpkgs.nixlore.dev>
References: <115974@nixpkgs.nixlore.dev> <115974.patch.d97968e29f1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115974#discussion_r592689664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/htmlcxx/default.nix b/pkgs/development/libraries/htmlcxx/default.nix
> @@ -9,12 +9,13 @@ stdenv.mkDerivation rec {
>      sha256 = "1hgmyiad3qgbpf2dvv2jygzj6jpz4dl3n8ds4nql68a4l9g2nm07";
>    };
>  
> +  buildInputs = [ libiconv ];

Is this only required for darwin?
