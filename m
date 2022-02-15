From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyqt5_sip: init at 12.9.1
Date: Tue, 15 Feb 2022 11:30:43 +0000
Message-ID: <160125.rc806733102@nixpkgs.nixlore.dev>
In-Reply-To: <160125.rc806644648@nixpkgs.nixlore.dev>
References: <160125@nixpkgs.nixlore.dev> <160125.rc806644648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160125#discussion_r806733102
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7357,6 +7357,8 @@ in {
>  
>    pyqt4 = callPackage ../development/python-modules/pyqt/4.x.nix { };
>  
> +  pyqt5_sip = callPackage ../development/python-modules/pyqt/sip.nix { };
> +

> can you put this after `pyqt5`?

Done.
