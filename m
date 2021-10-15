From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qcoro: init at 0.3.0
Date: Fri, 15 Oct 2021 15:34:58 +0000
Message-ID: <141581.rc729925925@nixpkgs.nixlore.dev>
In-Reply-To: <141581@nixpkgs.nixlore.dev>
References: <141581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141581#discussion_r729925925
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18861,6 +18861,8 @@ with pkgs;
>  
>    qca2 = callPackage ../development/libraries/qca2 { qt = qt4; };
>  
> +  qcoro = libsForQt5.callPackage ../development/libraries/qcoro {};

I'm not too familiar with packaging Qt libraries in Nix, but I think it should not be added to `all-packages.nix` if it is already in `qt5-packages.nix`
