From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] all-packages.nix: python3Packages recurse into pythonXXPackages
Date: Tue, 29 Mar 2022 08:18:14 +0000
Message-ID: <166029.rc837188169@nixpkgs.nixlore.dev>
In-Reply-To: <166029.patch.8448a71913af@nixpkgs.nixlore.dev>
References: <166029@nixpkgs.nixlore.dev> <166029.patch.8448a71913af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166029#discussion_r837188169
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14105,7 +14105,7 @@ with pkgs;
>    python27Packages = python27.pkgs;
>    python37Packages = python37.pkgs;
>    python38Packages = python38.pkgs;
> -  python39Packages = recurseIntoAttrs python39.pkgs;
> +  python39Packages = python39.pkgs;

I think we can just keep this one as well
