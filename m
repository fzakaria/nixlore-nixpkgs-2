From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgovirt: 0.3.8 -> 0.3.9, virt-viewer: touchups
Date: Sat, 04 Feb 2023 11:05:58 +0000
Message-ID: <214384.rc1096519206@nixpkgs.nixlore.dev>
In-Reply-To: <214384.rc1096113488@nixpkgs.nixlore.dev>
References: <214384@nixpkgs.nixlore.dev> <214384.rc1096113488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214384#discussion_r1096519206
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-viewer/default.nix b/pkgs/applications/virtualization/virt-viewer/default.nix
> @@ -54,6 +60,10 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  mesonFlags = [

It is only an empirical observation of the most common of several attribute orderings used in Nixpkgs. But setting it formally would require an RFC, for which we lack bandwidth at the moment. So until that is done, us GNOME maintainers decided to enforce it in GNOME-adjacent packages.
