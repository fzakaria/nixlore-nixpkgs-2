From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceportal: init at 2021-11-15
Date: Tue, 06 Sep 2022 14:56:27 +0000
Message-ID: <144131.rc963815243@nixpkgs.nixlore.dev>
In-Reply-To: <144131.patch.a6a21f9e2685@nixpkgs.nixlore.dev>
References: <144131@nixpkgs.nixlore.dev> <144131.patch.a6a21f9e2685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144131#discussion_r963815243
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1024,6 +1024,10 @@ with pkgs;
>  
>    useOldCXXAbi = makeSetupHook { } ../build-support/setup-hooks/use-old-cxx-abi.sh;
>  
> +  ical2org = callPackage ../tools/misc/ical2org {};

I guess this has been dropped since & that's why it shows up here?
needs removing
