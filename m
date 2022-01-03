From: "jbuchermn" <jbuchermn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Submit/newm
Date: Mon, 03 Jan 2022 08:45:28 +0000
Message-ID: <153264.rc777348077@nixpkgs.nixlore.dev>
In-Reply-To: <153264.rc777262033@nixpkgs.nixlore.dev>
References: <153264@nixpkgs.nixlore.dev> <153264.rc777262033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153264#discussion_r777348077
X-GitHub-Login: jbuchermn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34212,4 +34212,7 @@ with pkgs;
>    };
>  
>    zthrottle = callPackage ../tools/misc/zthrottle { };
> +
> +  pywm = callPackage ../development/python-modules/pywm {};
> +  newm = callPackage ../applications/window-managers/newm {};

Thank you for your review; I adjusted the placing of both packages
