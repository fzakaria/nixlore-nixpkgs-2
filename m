From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.perf: apply upstream patch for binutils-2.39
Date: Wed, 17 Aug 2022 05:44:37 +0000
Message-ID: <186318.rc947473619@nixpkgs.nixlore.dev>
In-Reply-To: <186318.rc947293455@nixpkgs.nixlore.dev>
References: <186318@nixpkgs.nixlore.dev> <186318.rc947293455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186318#discussion_r947473619
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/perf.nix b/pkgs/os-specific/linux/kernel/perf.nix
> @@ -15,6 +15,13 @@ stdenv.mkDerivation {
>  
>    inherit (kernel) src;

I don't understand this assert. It does not mention binutils version in the constraints. Where does that requirement come from?

Also note that `master` branch does not yet have `binutils-2.39`.
