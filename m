From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enyo-launcher: 2.0.2 -> 2.0.5, renamed from enyo-doom
Date: Thu, 08 Sep 2022 21:45:04 +0000
Message-ID: <188557.rc966446469@nixpkgs.nixlore.dev>
In-Reply-To: <188557.rc966379742@nixpkgs.nixlore.dev>
References: <188557@nixpkgs.nixlore.dev> <188557.rc966379742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188557#discussion_r966446469
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32838,6 +32838,8 @@ with pkgs;
>    endless-sky = callPackage ../games/endless-sky { };
>  
>    enyo-doom = libsForQt5.callPackage ../games/enyo-doom { };

The manual says that there's no policy. IMHO it seems a bit pointless to keep both versions side-by-side just because there exists an archived repository on gitlab. I don't know the software but judging by versioning conventions 2.0.5 should be at least as good as 2.0.2. Feel free to correct me.
