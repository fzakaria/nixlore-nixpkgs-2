From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] target-isns: init at 0.6.8
Date: Sat, 09 Jan 2021 20:48:00 +0000
Message-ID: <108866.rc554471153@nixpkgs.nixlore.dev>
In-Reply-To: <108866.rc554454606@nixpkgs.nixlore.dev>
References: <108866@nixpkgs.nixlore.dev> <108866.rc554454606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108866#discussion_r554471153
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7786,6 +7786,8 @@ in
>  
>    targetcli = callPackage ../os-specific/linux/targetcli { };
>  
> +  targetisns = callPackage ../os-specific/linux/targetisns { };

`openiscsi` and `openisns` are then inconsistent in the same way: the package name is `open-iscsi` but directory and attribute are called `openiscsi`. I changed everything to `target-isns` to be consistent.
