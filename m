From: "tiagolobocastro" <tiagolobocastro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p3x-onenote: init at 2020.10.111
Date: Sun, 06 Sep 2020 20:41:05 +0000
Message-ID: <97055.rc484111794@nixpkgs.nixlore.dev>
In-Reply-To: <97055.rc484077594@nixpkgs.nixlore.dev>
References: <97055@nixpkgs.nixlore.dev> <97055.rc484077594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97055#discussion_r484111794
X-GitHub-Login: tiagolobocastro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/p3x-onenote/default.nix b/pkgs/applications/office/p3x-onenote/default.nix
> @@ -0,0 +1,57 @@
> +{ stdenv, appimageTools, autoPatchelfHook, desktop-file-utils
> +  , fetchurl, runtimeShell }:

thanks, I've upped it since runtimeShell is now removed
