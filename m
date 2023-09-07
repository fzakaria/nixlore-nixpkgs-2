From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Thu, 07 Sep 2023 12:53:41 +0000
Message-ID: <253711.rc1318560188@nixpkgs.nixlore.dev>
In-Reply-To: <253711@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1318560188
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lzmaffi/default.nix b/pkgs/development/python-modules/lzmaffi/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.3.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0005ldzgmjhp4w5phzzdqfsnbarqqs6c7yc8rbmi3caxlsgkfl80";
> +  };
> +
> +  buildInputs = [ pkgs.xz ];

Here too
