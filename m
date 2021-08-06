From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.loca: init at 2.0.1
Date: Fri, 06 Aug 2021 08:37:48 +0000
Message-ID: <132863.rc684058562@nixpkgs.nixlore.dev>
In-Reply-To: <132863.patch.8a31d7840f45@nixpkgs.nixlore.dev>
References: <132863@nixpkgs.nixlore.dev> <132863.patch.8a31d7840f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132863#discussion_r684058562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/loca/default.nix b/pkgs/development/python-modules/loca/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromSourcehut {
> +    owner = "~cnx";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1l6jimw3wd81nz1jrzsfw1zzsdm0jm998xlddcqaq0h38sx69w8g";
> +  };
> +
> +  doCheck = false;

Why did you disable tests?
