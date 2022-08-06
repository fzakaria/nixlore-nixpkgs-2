From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapid-photo-downloader: 0.9.18 -> 0.9.33
Date: Sat, 06 Aug 2022 17:55:06 +0000
Message-ID: <180566.rc939556337@nixpkgs.nixlore.dev>
In-Reply-To: <180566.patch.95fdcb2ca311@nixpkgs.nixlore.dev>
References: <180566@nixpkgs.nixlore.dev> <180566.patch.95fdcb2ca311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180566#discussion_r939556337
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/show-in-file-manager/default.nix b/pkgs/development/python-modules/show-in-file-manager/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "1.1.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1nrsmdms4zhhkqyggqs5srm4l340qclz00ld0dxj37jvhx56xl8m";
> +  };
> +
> +  buildInputs = [ pyxdg packaging ];

Are these required during build or at runtime? If during runtime, would propagatedBuildInputs fit better?
