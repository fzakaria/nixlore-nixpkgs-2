From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxdomain: init at 1.0.1
Date: Wed, 28 Oct 2020 19:37:59 +0000
Message-ID: <101669.rc513711466@nixpkgs.nixlore.dev>
In-Reply-To: <101669.rc513171089@nixpkgs.nixlore.dev>
References: <101669@nixpkgs.nixlore.dev> <101669.rc513171089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101669#discussion_r513711466
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5902,6 +5902,8 @@ in
>  
>    nwdiag = with python3Packages; toPythonApplication nwdiag;
>  
> +  nxdomain = python3.pkgs.callPackage ../tools/networking/nxdomain { };

The PR was merged before I could apply your feedback. I'll do that the next time I need to update the package. Thanks.
