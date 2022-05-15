From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nnpdf: init at 4.0.4
Date: Sun, 15 May 2022 16:32:56 +0000
Message-ID: <173156.rc873193637@nixpkgs.nixlore.dev>
In-Reply-To: <173156.rc873192044@nixpkgs.nixlore.dev>
References: <173156@nixpkgs.nixlore.dev> <173156.rc873192044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173156#discussion_r873193637
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/validphys2/default.nix b/pkgs/development/python-modules/validphys2/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace src/validphys/version.py \
> +      --replace '= __give_git()' '= "${version}"'
> +  '';
> +
> +  propagatedBuildInputs = [
> +    nnpdf

This now is a reference to `pythonPackages.nnpdf`
