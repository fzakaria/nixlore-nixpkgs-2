From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pdb2pqr: init at 3.6.1
Date: Fri, 19 May 2023 16:43:58 +0000
Message-ID: <231095.rc1199167393@nixpkgs.nixlore.dev>
In-Reply-To: <231095.patch.22716330eb97@nixpkgs.nixlore.dev>
References: <231095@nixpkgs.nixlore.dev> <231095.patch.22716330eb97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231095#discussion_r1199167393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7242,6 +7244,8 @@ self: super: with self; {
>  
>    pcpp = callPackage ../development/python-modules/pcpp { };
>  
> +  pdb2pqr = callPackage ../development/python-modules/pdb2pqr { };

Has this a lib part? Otherwise this entry should be removed.
