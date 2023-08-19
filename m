From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Sat, 19 Aug 2023 13:36:23 +0000
Message-ID: <247256.rc1299187538@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1288495596@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1288495596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1299187538
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/default.nix
> @@ -89,12 +97,18 @@ let
>      dontDisableStatic = true;
>      configureFlags = [
>        "--with-systemdsystemunitdir=/var/empty"
> +      "--enable-devel-logging"

It still feels like something we shouldn't enable by default though.
