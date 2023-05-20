From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages311.pysha3: replace with safe-pysha3
Date: Sat, 20 May 2023 10:59:21 +0000
Message-ID: <232845.rc1199596918@nixpkgs.nixlore.dev>
In-Reply-To: <232845.patch.07f20d650872@nixpkgs.nixlore.dev>
References: <232845@nixpkgs.nixlore.dev> <232845.patch.07f20d650872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232845#discussion_r1199596918
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -225,6 +225,7 @@ mapAliases ({
>    Pyro4 = pyro4; # added 2023-02-19
>    Pyro5 = pyro5; # added 2023-02-19
>    PyRSS2Gen = pyrss2gen; # added 2023-02-19
> +  pysha3 = safe-pysha3; # added 2023-05-19

Probably just deprecate it instead, if additional postPatch is needed.
