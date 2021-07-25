From: "akho" <akho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xplugd: init at 1.4
Date: Sun, 25 Jul 2021 16:09:20 +0000
Message-ID: <131368.rc676167824@nixpkgs.nixlore.dev>
In-Reply-To: <131368.rc676147942@nixpkgs.nixlore.dev>
References: <131368@nixpkgs.nixlore.dev> <131368.rc676147942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131368#discussion_r676167824
X-GitHub-Login: akho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28289,6 +28289,8 @@ in
>  
>    xpdf = libsForQt5.callPackage ../applications/misc/xpdf { };
>  
> +  xplugd = callPackage ../tools/X11/xplugd {};

Yeah, I’ve inserted before xpointerbarrier, which follows alphabetically in tools/X11. Thanks for the suggestion.
