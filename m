From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep: init at 0.92.0
Date: Fri, 13 May 2022 13:05:21 +0000
Message-ID: <172808.rc872380281@nixpkgs.nixlore.dev>
In-Reply-To: <172808.patch.1b7b0c44bf67@nixpkgs.nixlore.dev>
References: <172808@nixpkgs.nixlore.dev> <172808.patch.1b7b0c44bf67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172808#discussion_r872380281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9368,6 +9368,8 @@ in {
>  
>    semantic-version = callPackage ../development/python-modules/semantic-version { };
>  
> +  semgrep = callPackage ../development/python-modules/semgrep { };

If it is just a cli tool we do not want an entry in pythonPackages to be free to overwrite dependency packages.
