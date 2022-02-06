From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lookatme: init at 2.3.2
Date: Sun, 06 Feb 2022 14:17:46 +0000
Message-ID: <158323.rc800186203@nixpkgs.nixlore.dev>
In-Reply-To: <158323.patch.6f2cabd82c82@nixpkgs.nixlore.dev>
References: <158323@nixpkgs.nixlore.dev> <158323.patch.6f2cabd82c82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158323#discussion_r800186203
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34751,4 +34751,6 @@ with pkgs;
>    honeytail = callPackage ../servers/tracing/honeycomb/honeytail { };
>  
>    honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
> +
> +  lookatme = callPackage ../tools/misc/lookatme {};

I didn't spot this before, all-packages is sorted alphabetically and not which package is the newest
