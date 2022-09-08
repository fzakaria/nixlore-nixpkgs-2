From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 12:05:55 +0000
Message-ID: <190129.rc965870914@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc965504605@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc965504605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965870914
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
> @@ -0,0 +1,280 @@
> +{ stdenv

6.0.108 is currently the latest supported for source build: https://github.com/dotnet/source-build#support

Eventually I'll look at what's required to build newer versions, but I think these supported ones will still be needed to bootstrap.

I do know that 6.0.108 will build with the binary distro of 6.0.107 or with itself as bootstrap, but not with 6.0.400.
