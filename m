From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jpylyzer: 1.18.0 -> 2.0.0
Date: Sun, 21 Mar 2021 20:17:40 +0000
Message-ID: <94098.rc598331736@nixpkgs.nixlore.dev>
In-Reply-To: <94098.rc598331308@nixpkgs.nixlore.dev>
References: <94098@nixpkgs.nixlore.dev> <94098.rc598331308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94098#discussion_r598331736
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jpylyzer/default.nix b/pkgs/development/python-modules/jpylyzer/default.nix
> @@ -2,24 +2,28 @@
> [...]
>    };
>  
>    propagatedBuildInputs = [ six ];
>  
> -  # there don't appear to be any in-tree tests as such, but the builder's automatic
> -  # runner seems to be upset by the project layout
> -  doCheck = false;
> +  checkInputs = [ pytest ];

lol. I don't know if it even existed when I opened this PR.
