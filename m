From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compdb: init at 0.2.0
Date: Mon, 23 Jan 2023 13:30:02 +0000
Message-ID: <210570.rc1084058518@nixpkgs.nixlore.dev>
In-Reply-To: <210570.rc1083747684@nixpkgs.nixlore.dev>
References: <210570@nixpkgs.nixlore.dev> <210570.rc1083747684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210570#discussion_r1084058518
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38609,4 +38609,6 @@ with pkgs;
>    tubekit = callPackage ../applications/networking/cluster/tubekit/wrapper.nix { };
>  
>    tubekit-unwrapped = callPackage ../applications/networking/cluster/tubekit { };
> +
> +  compdb = python3Packages.callPackage ../development/python-modules/compdb { };

Roughly sorted, actually. Humans do make mistakes.
