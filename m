From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgovirt: 0.3.8 -> 0.3.9, virt-viewer: touchups
Date: Sat, 04 Feb 2023 14:03:20 +0000
Message-ID: <214384.rc1096540760@nixpkgs.nixlore.dev>
In-Reply-To: <214384.rc1096113488@nixpkgs.nixlore.dev>
References: <214384@nixpkgs.nixlore.dev> <214384.rc1096113488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214384#discussion_r1096540760
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-viewer/default.nix b/pkgs/applications/virtualization/virt-viewer/default.nix
> @@ -54,6 +60,10 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  mesonFlags = [

If the vast majority of GNOME maintainers agree on a style for GNOME-adjacent packages only, that's fine by me. I don't think that needs an RFC. In my eyes, an RFC would only be necessary if you wanted to decide this e.g. for all of Nixpkgs, not just a pretty homogenic subset.
