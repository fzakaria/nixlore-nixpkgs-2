From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enyo-launcher: 2.0.2 -> 2.0.5, renamed from enyo-doom
Date: Fri, 09 Sep 2022 15:38:19 +0000
Message-ID: <188557.rc967215042@nixpkgs.nixlore.dev>
In-Reply-To: <188557.rc966379742@nixpkgs.nixlore.dev>
References: <188557@nixpkgs.nixlore.dev> <188557.rc966379742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188557#discussion_r967215042
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32838,6 +32838,8 @@ with pkgs;
>    endless-sky = callPackage ../games/endless-sky { };
>  
>    enyo-doom = libsForQt5.callPackage ../games/enyo-doom { };

Imho it's nicer and simpler to do `enyo-doom = enyo-launcher; # Added 9/9/2022`. Otherwise you nailed it
