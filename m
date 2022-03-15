From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyinfra: init at 1.7
Date: Tue, 15 Mar 2022 13:44:26 +0000
Message-ID: <164252.rc826989424@nixpkgs.nixlore.dev>
In-Reply-To: <164252.rc826950699@nixpkgs.nixlore.dev>
References: <164252@nixpkgs.nixlore.dev> <164252.rc826950699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164252#discussion_r826989424
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8305,6 +8305,8 @@ in {
>  
>    pyeverlights = callPackage ../development/python-modules/pyeverlights { };
>  
> +  pyinfra = callPackage ../development/python-modules/pyinfra { };

Addressed with f00e1ab
