From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages: removes Python2 broken packages
Date: Thu, 21 Oct 2021 20:14:16 +0000
Message-ID: <141794.rc734013876@nixpkgs.nixlore.dev>
In-Reply-To: <141794.patch.e0a8bd875e86@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev> <141794.patch.e0a8bd875e86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794#discussion_r734013876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9783,16 +9783,16 @@ in {
> [...]
>        withGtk2 = false;
>        withWebKit = true;
>      };
>    };
>  
> -  wxPython_4_1 = callPackage ../development/python-modules/wxPython/4.1.nix {
> -    wxGTK = pkgs.wxGTK31.override {
> +  wxPython_4_0 = callPackage ../development/python-modules/wxPython/4.0.nix {

Where did wxPython_4_1 go?
