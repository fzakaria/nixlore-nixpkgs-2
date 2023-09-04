From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dungeondraft: init at 1.1.0.6
Date: Mon, 04 Sep 2023 11:45:29 +0000
Message-ID: <253034.rc1314842283@nixpkgs.nixlore.dev>
In-Reply-To: <253034.rc1314400002@nixpkgs.nixlore.dev>
References: <253034@nixpkgs.nixlore.dev> <253034.rc1314400002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253034#discussion_r1314842283
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/dungeondraft/default.nix b/pkgs/applications/graphics/dungeondraft/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +, dpkg
> +, xorg
> +, libGL
> +, udev
> +, pulseaudio
> +, libkrb5
> +, zlib
> +}:

> By the same syntax guide and the other packages I've looked at, the formatting I had should be right. Is this a newer standard that hasn't been published online and the other packages haven't been updated to yet?

Ultimately this isn't blocking, this is just a suggestion. This is how [alejandra](https://github.com/kamadorueda/alejandra) would format it.
