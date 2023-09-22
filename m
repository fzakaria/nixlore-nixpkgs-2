From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] controku: init at 1.1.0
Date: Fri, 22 Sep 2023 03:49:00 +0000
Message-ID: <256009.rc1333846804@nixpkgs.nixlore.dev>
In-Reply-To: <256009.rc1333834228@nixpkgs.nixlore.dev>
References: <256009@nixpkgs.nixlore.dev> <256009.rc1333834228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256009#discussion_r1333846804
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ssdpy/default.nix b/pkgs/development/python-modules/ssdpy/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  nativeBuildInputs = [ setuptools ];
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/MoshiBin/ssdpy/releases/tag/${version}";
> +    description = "A lightweight, compatible SSDP library for Python.";
> +    homepage = "https://github.com/MoshiBin/ssdpy";
> +    license = licenses.mit;
> +    maintainers = [ ];

Usually there is no need to be an expert to maintain a package. 
Further, if this lib is a dependency of your main target (controku), it comes to reason you are interested in keep it up-to-date with that target.
