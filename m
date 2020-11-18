From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libmtp, libgphoto2, gphoto2: Switch to Github, allow building from repo
Date: Wed, 18 Nov 2020 00:08:51 +0000
Message-ID: <104000.rc525608185@nixpkgs.nixlore.dev>
In-Reply-To: <104000.rc525126645@nixpkgs.nixlore.dev>
References: <104000@nixpkgs.nixlore.dev> <104000.rc525126645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104000#discussion_r525608185
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgphoto2/default.nix b/pkgs/development/libraries/libgphoto2/default.nix
> @@ -33,8 +48,6 @@ stdenv.mkDerivation rec {
>        MTP, and other vendor specific protocols for controlling and transferring data
>        from digital cameras.
>      '';
> -    version = "2.5.23";
> -    tag = "libgphoto2-2_5_23-release";
>      # XXX: the homepage claims LGPL, but several src files are lgpl21Plus

I recognized the writing style as mine, but I didn't remember writing that comment. 

Git blame claims I wrote it 8 years ago!

The upstream project now reports: [GNU Lesser General Public License v2.1](https://github.com/gphoto/libgphoto2/blob/master/COPYING). Let's use that.
