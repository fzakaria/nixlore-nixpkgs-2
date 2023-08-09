From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Wed, 09 Aug 2023 13:55:55 +0000
Message-ID: <247256.rc1288524755@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1288495596@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1288495596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1288524755
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/default.nix
> @@ -89,12 +97,18 @@ let
>      dontDisableStatic = true;
>      configureFlags = [
>        "--with-systemdsystemunitdir=/var/empty"
> +      "--enable-devel-logging"

It allows you to customize logs at source file level, here is a small patch in my test instance running as a NixOS container
![image](https://github.com/NixOS/nixpkgs/assets/15693688/3ea4e718-6572-4959-a5e3-dcfc4bdff27b)
