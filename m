From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.blinkstick: blinkstick: 1.2.0 -> unstable-2023-05-04
Date: Mon, 09 Oct 2023 12:40:41 +0000
Message-ID: <246177.rc1350255981@nixpkgs.nixlore.dev>
In-Reply-To: <246177.patch.ff16588aa6a5@nixpkgs.nixlore.dev>
References: <246177@nixpkgs.nixlore.dev> <246177.patch.ff16588aa6a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246177#discussion_r1350255981
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blinkstick/default.nix b/pkgs/development/python-modules/blinkstick/default.nix
> @@ -1,35 +1,26 @@
> [...]
> -  # has line ending issues after 1.2.0
> -  postPatch = ''
> -    substituteInPlace setup.py --replace "pyusb==1.0.0" "pyusb>=1.0.0"
> -  '';
> -
>    propagatedBuildInputs = [ pyusb ];
>  
> -  # Project has no tests

Please don't remove this comment
