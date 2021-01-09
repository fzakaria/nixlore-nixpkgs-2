From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] target-isns: init at 0.6.8
Date: Sat, 09 Jan 2021 18:00:37 +0000
Message-ID: <108866.rc554454606@nixpkgs.nixlore.dev>
In-Reply-To: <108866.patch.abd767dce92b@nixpkgs.nixlore.dev>
References: <108866@nixpkgs.nixlore.dev> <108866.patch.abd767dce92b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108866#discussion_r554454606
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7786,6 +7786,8 @@ in
>  
>    targetcli = callPackage ../os-specific/linux/targetcli { };
>  
> +  targetisns = callPackage ../os-specific/linux/targetisns { };

The attribute and folder name should probably match the `pname`.
