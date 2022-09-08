From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enyo-launcher: 2.0.2 -> 2.0.5, renamed from enyo-doom
Date: Thu, 08 Sep 2022 20:18:13 +0000
Message-ID: <188557.rc966383949@nixpkgs.nixlore.dev>
In-Reply-To: <188557.rc966379742@nixpkgs.nixlore.dev>
References: <188557@nixpkgs.nixlore.dev> <188557.rc966379742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188557#discussion_r966383949
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32838,6 +32838,8 @@ with pkgs;
>    endless-sky = callPackage ../games/endless-sky { };
>  
>    enyo-doom = libsForQt5.callPackage ../games/enyo-doom { };

I was about to say, ~~it seems as though~~ upstream simply renamed the project. We might want to remove and alias the old derivation then. @tadfisher what do you think?
