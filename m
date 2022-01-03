From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] janet: 1.16.1 -> 1.20.0
Date: Mon, 03 Jan 2022 08:23:18 +0000
Message-ID: <150618.rc777339442@nixpkgs.nixlore.dev>
In-Reply-To: <150618.rc777322679@nixpkgs.nixlore.dev>
References: <150618@nixpkgs.nixlore.dev> <150618.rc777322679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150618#discussion_r777339442
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
> @@ -1,28 +1,15 @@
> [...]
> -  postPatch = ''
> -    substituteInPlace jpm \
> -      --replace '/usr/bin/env janet' $out/bin/janet \
> -      --replace /usr/local/lib/janet $out/lib \
> -      --replace /usr/local           $out
> -
> -    substituteInPlace janet.1 \
> -      --replace /usr/local/lib/janet $out/lib

It was updating a man page, but the update doesn't really affect anything useful imo.
