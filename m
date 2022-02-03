From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nsxiv: init at 27.1
Date: Thu, 03 Feb 2022 10:14:36 +0000
Message-ID: <141497.rc798409929@nixpkgs.nixlore.dev>
In-Reply-To: <141497.rc728067811@nixpkgs.nixlore.dev>
References: <141497@nixpkgs.nixlore.dev> <141497.rc728067811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141497#discussion_r798409929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27659,6 +27659,8 @@ with pkgs;
>  
>    sxiv = callPackage ../applications/graphics/sxiv { };

Also we would need to delete `applications/graphics/sxiv`.
