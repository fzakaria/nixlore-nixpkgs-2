From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nsxiv: init at 27.1
Date: Wed, 13 Oct 2021 13:33:04 +0000
Message-ID: <141497.rc728067811@nixpkgs.nixlore.dev>
In-Reply-To: <141497.patch.533fcda0ed67@nixpkgs.nixlore.dev>
References: <141497@nixpkgs.nixlore.dev> <141497.patch.533fcda0ed67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141497#discussion_r728067811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27659,6 +27659,8 @@ with pkgs;
>  
>    sxiv = callPackage ../applications/graphics/sxiv { };

Do we even need this now? Maybe we can drop it and alias it to the new name.
