From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.stable: 2.7.0 -> 2.8.0
Date: Thu, 21 Apr 2022 17:06:47 +0000
Message-ID: <169477.rc855407048@nixpkgs.nixlore.dev>
In-Reply-To: <169477.patch.b555b6434649@nixpkgs.nixlore.dev>
References: <169477@nixpkgs.nixlore.dev> <169477.patch.b555b6434649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169477#discussion_r855407048
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -38,59 +38,10 @@ let
>          aws-sdk-cpp = aws-sdk-cpp-nix;
>        };
>  in lib.makeExtensible (self: {
> -  nix_2_3 = (common rec {

NAK.

Please don't do this.

Just bump the package and leave the rest of this alone.

It has been discussed multiple times and many people rely on those.
