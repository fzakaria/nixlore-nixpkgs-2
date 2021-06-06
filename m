From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin bootstrap-tools bump LLVM to 11
Date: Sun, 06 Jun 2021 17:31:54 +0000
Message-ID: <121055.rc646163146@nixpkgs.nixlore.dev>
In-Reply-To: <121055.rc646160625@nixpkgs.nixlore.dev>
References: <121055@nixpkgs.nixlore.dev> <121055.rc646160625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121055#discussion_r646163146
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
> @@ -63,21 +63,28 @@ appleDerivation' stdenv {
> [...]
> -    #define TARGET_OS_OSX           1
> -    #define TARGET_OS_WIN32         0
> -    #define TARGET_OS_UNIX          0
> -    #define TARGET_OS_EMBEDDED      0
> -    #define TARGET_OS_IPHONE        0
> -    #define TARGET_IPHONE_SIMULATOR 0
> -    #define TARGET_OS_LINUX         0
> +    #define TARGET_OS_MAC               1

I'm still building the intermediate bootstrap-tools to verify that the preFixup hook actually works as expected btw.
