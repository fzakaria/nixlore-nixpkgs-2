From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] md-tangle: init at 1.9.1
Date: Fri, 09 Jul 2021 22:50:26 +0000
Message-ID: <129785.rc667244845@nixpkgs.nixlore.dev>
In-Reply-To: <129785.patch.68ab64ca7769@nixpkgs.nixlore.dev>
References: <129785@nixpkgs.nixlore.dev> <129785.patch.68ab64ca7769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129785#discussion_r667244845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32274,4 +32274,6 @@ in
>    zthrottle = callPackage ../tools/misc/zthrottle { };
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  md-tangle = callPackage ../development/tools/md-tangle { };

Please sort this entry.
