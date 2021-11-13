From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.jedi-lanugage-server: init at 0.34.8
Date: Sat, 13 Nov 2021 20:06:00 +0000
Message-ID: <145372.rc748760729@nixpkgs.nixlore.dev>
In-Reply-To: <145372.rc748754613@nixpkgs.nixlore.dev>
References: <145372@nixpkgs.nixlore.dev> <145372.rc748754613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145372#discussion_r748760729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jedi-language-server/default.nix b/pkgs/development/python-modules/jedi-language-server/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    owner = "pappasam";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-mJGgDDjPZXde4M4OHwj81KYoaFXFAwOZ+v18YE+arFE=";
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry

Then we would need patching. If you don't feel comfortable doing that it is not a problem.
