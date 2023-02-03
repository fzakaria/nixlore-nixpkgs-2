From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgovirt: 0.3.8 -> 0.3.9, virt-viewer: touchups
Date: Fri, 03 Feb 2023 18:17:16 +0000
Message-ID: <214384.rc1096113488@nixpkgs.nixlore.dev>
In-Reply-To: <214384.patch.81b570789390@nixpkgs.nixlore.dev>
References: <214384@nixpkgs.nixlore.dev> <214384.patch.81b570789390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214384#discussion_r1096113488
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

By convention, flags go after inputs, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887. Or more complete https://github.com/jtojnar/nixpkgs-hammering/blob/1b038ef38fececb39b65a4cdfa7273ed9d9359b4/explanations/attribute-ordering.md
