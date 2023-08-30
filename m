From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Wed, 30 Aug 2023 00:22:10 +0000
Message-ID: <247256.rc1309471904@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1288495596@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1288495596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1309471904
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

I removed it then
