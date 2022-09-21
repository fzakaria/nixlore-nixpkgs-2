From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitch: init at 0.1.6
Date: Wed, 21 Sep 2022 04:51:54 +0000
Message-ID: <192145.rc976032485@nixpkgs.nixlore.dev>
In-Reply-To: <192145.patch.f80f96218c7a@nixpkgs.nixlore.dev>
References: <192145@nixpkgs.nixlore.dev> <192145.patch.f80f96218c7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192145#discussion_r976032485
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37237,4 +37237,6 @@ with pkgs;
>    swaysettings = callPackage ../applications/misc/swaysettings { };
>  
>    aitrack = libsForQt5.callPackage ../applications/misc/aitrack { };
> +
> +  nitch = callPackage ../tools/misc/nitch { };

There's a tools section here (search for `### TOOLS`) - please use that one and keep the list vaguely alphabetical.
