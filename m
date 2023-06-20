From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obfs4: 0.0.14 -> 0.1.0
Date: Tue, 20 Jun 2023 19:14:54 +0000
Message-ID: <238430.rc1235720408@nixpkgs.nixlore.dev>
In-Reply-To: <238430.patch.512b0805df27@nixpkgs.nixlore.dev>
References: <238430@nixpkgs.nixlore.dev> <238430.patch.512b0805df27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238430#discussion_r1235720408
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/obfs4/default.nix b/pkgs/tools/networking/obfs4/default.nix
> @@ -2,25 +2,28 @@
> [...]
>      domain = "gitlab.torproject.org";
>      group = "tpo";
>      owner = "anti-censorship/pluggable-transports";
> -    repo = "obfs4";
> -    rev = "obfs4proxy-${version}";
> -    sha256 = "sha256-/d1qub/mhEzzLQFytgAlhz8ukIC9d+GPK2Hfi3NMv+M=";
> +    # We don't use pname = lyrebird and we use the old obfs4 name as the first
> +    # will collide with lyrebird Gtk3 program.

These comments seems to be at the wrong place. Shouldn't it be just before `pname` ?
