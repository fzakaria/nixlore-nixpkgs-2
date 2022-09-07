From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceportal: init at 2021-11-15
Date: Wed, 07 Sep 2022 05:41:18 +0000
Message-ID: <144131.rc964401976@nixpkgs.nixlore.dev>
In-Reply-To: <144131.rc963815243@nixpkgs.nixlore.dev>
References: <144131@nixpkgs.nixlore.dev> <144131.rc963815243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144131#discussion_r964401976
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1024,6 +1024,10 @@ with pkgs;
>  
>    useOldCXXAbi = makeSetupHook { } ../build-support/setup-hooks/use-old-cxx-abi.sh;
>  
> +  ical2org = callPackage ../tools/misc/ical2org {};

I am not sure what you're asking, this PR is about `iceportal`. The above line was a rebase mistake by me and is removed.
