From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxPython: 4.2.0
Date: Sun, 02 Oct 2022 12:15:47 +0000
Message-ID: <193452.rc985230287@nixpkgs.nixlore.dev>
In-Reply-To: <193452.patch.1fa2f2dd0244@nixpkgs.nixlore.dev>
References: <193452@nixpkgs.nixlore.dev> <193452.patch.1fa2f2dd0244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193452#discussion_r985230287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11868,6 +11868,12 @@ in {
> [...]
>    };
>  
> +  wxPython_4_2 = callPackage ../development/python-modules/wxPython/4.2.nix {
> +    wxGTK = pkgs.wxGTK31.override {
> +      withGtk2 = false;
> +      withWebKit = true;
> +    };
> +  };

This is really not what we want for python Packages. How can we reduce the duplicated?
