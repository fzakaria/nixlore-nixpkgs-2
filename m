From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] controku: init at 1.1.0
Date: Fri, 22 Sep 2023 03:18:25 +0000
Message-ID: <256009.rc1333834848@nixpkgs.nixlore.dev>
In-Reply-To: <256009.rc1333834228@nixpkgs.nixlore.dev>
References: <256009@nixpkgs.nixlore.dev> <256009.rc1333834228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256009#discussion_r1333834848
X-GitHub-Login: mjm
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

I will maintain it if that's what's required, but I don't really know anything about the library. I just needed it as a dependency of controku that wasn't already packaged.
