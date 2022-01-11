From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Displaylink 55beta evdi v1100
Date: Tue, 11 Jan 2022 22:36:10 +0000
Message-ID: <154647.rc782577207@nixpkgs.nixlore.dev>
In-Reply-To: <154647.patch.32c5f80a1489@nixpkgs.nixlore.dev>
References: <154647@nixpkgs.nixlore.dev> <154647.patch.32c5f80a1489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154647#discussion_r782577207
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
> @@ -2,15 +2,19 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "evdi";
> -  version = "unstable-2021-07-07";
> +  version = "v1.10.0";

Don't leave `v` prefix here. Instead use `rev = "v${version}"` below.
