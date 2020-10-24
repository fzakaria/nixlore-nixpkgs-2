From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_zen: 5.8.13 -> 5.9.3
Date: Sat, 24 Oct 2020 13:36:10 +0000
Message-ID: <100645.rc511456201@nixpkgs.nixlore.dev>
In-Reply-To: <100645.patch.c633a2e8fb85@nixpkgs.nixlore.dev>
References: <100645@nixpkgs.nixlore.dev> <100645.patch.c633a2e8fb85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100645#discussion_r511456201
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-zen.nix b/pkgs/os-specific/linux/kernel/linux-zen.nix
> @@ -12,12 +12,12 @@ buildLinux (args // {
>      owner = "zen-kernel";
>      repo = "zen-kernel";
>      rev = "v${version}-zen1";

I think we need -zen2 for fsync support. Currently compiling...
