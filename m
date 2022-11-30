From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: condition python2 behind new withPython argument
Date: Wed, 30 Nov 2022 13:39:12 +0000
Message-ID: <203395.rc1035981029@nixpkgs.nixlore.dev>
In-Reply-To: <203395.patch.d3b71d535cb6@nixpkgs.nixlore.dev>
References: <203395@nixpkgs.nixlore.dev> <203395.patch.d3b71d535cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203395#discussion_r1035981029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -48,6 +47,8 @@
>  , AppKit
>  , Cocoa
>  , gtk-mac-integration-gtk2
> +, withPython ? false
> +, python2 ? null

Why do we need the ? null here? We are not going to drop the python2 package from the tree.

#203752
