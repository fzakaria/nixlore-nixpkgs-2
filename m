From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hcloud: 1.16.0 -> 1.17.0
Date: Thu, 30 Jun 2022 07:42:09 +0000
Message-ID: <179540.rc910708146@nixpkgs.nixlore.dev>
In-Reply-To: <179540.rc909523463@nixpkgs.nixlore.dev>
References: <179540@nixpkgs.nixlore.dev> <179540.rc909523463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179540#discussion_r910708146
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hcloud/default.nix b/pkgs/development/python-modules/hcloud/default.nix
> @@ -30,6 +31,8 @@ buildPythonPackage rec {
>      pytest --ignore=tests/integration
>    '';
>  
> +  passthru.updateScript = nix-update-script { attrPath = "python3Packages.hcloud"; };

Removed, thanks.
