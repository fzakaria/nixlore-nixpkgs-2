From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.smugline,pythonPackages.smugpy: remove
Date: Tue, 03 Nov 2020 16:55:36 +0000
Message-ID: <102610.rc516816304@nixpkgs.nixlore.dev>
In-Reply-To: <102610.rc516804821@nixpkgs.nixlore.dev>
References: <102610@nixpkgs.nixlore.dev> <102610.rc516804821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102610#discussion_r516816304
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7187,8 +7187,6 @@ in
>  
>    smu = callPackage ../tools/text/smu { };
>  
> -  smugline = python3Packages.smugline;

OK, thank you for advice!
