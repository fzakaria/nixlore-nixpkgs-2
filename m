From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meerk40t: init at 0.8.0031
Date: Sun, 02 Oct 2022 19:34:21 +0000
Message-ID: <190587.rc985285625@nixpkgs.nixlore.dev>
In-Reply-To: <190587.rc983318700@nixpkgs.nixlore.dev>
References: <190587@nixpkgs.nixlore.dev> <190587.rc983318700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190587#discussion_r985285625
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11780,6 +11780,13 @@ in {
>      };
>    };
>  
> +  wxPython_4_2 = callPackage ../development/python-modules/wxPython/4.2.nix {
> +    wxGTK = pkgs.wxGTK32.override {
> +      withWebKit = true;
> +    };
> +  };

No idea.
