From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libmtp, libgphoto2, gphoto2: Switch to Github, allow building from repo
Date: Tue, 17 Nov 2020 23:28:42 +0000
Message-ID: <104000.rc525593761@nixpkgs.nixlore.dev>
In-Reply-To: <104000.rc525126645@nixpkgs.nixlore.dev>
References: <104000@nixpkgs.nixlore.dev> <104000.rc525126645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104000#discussion_r525593761
X-GitHub-Login: nh2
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

It's [a way to indicate a sort of TODO or ugliness note](https://stackoverflow.com/questions/1452934/what-is-the-meaning-of-xxx-in-code-comments), but I don't think it's good, exactly because it isn't obvious what it means.
