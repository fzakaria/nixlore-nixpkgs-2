From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 1.18.2-1 -> 1.18.3-0
Date: Sun, 05 Feb 2023 22:52:40 +0000
Message-ID: <214298.rc1096823441@nixpkgs.nixlore.dev>
In-Reply-To: <214298.patch.38e0e4511807@nixpkgs.nixlore.dev>
References: <214298@nixpkgs.nixlore.dev> <214298.patch.38e0e4511807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214298#discussion_r1096823441
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -3,6 +3,12 @@
>  , buildGoModule
>  , fetchurl
>  , makeWrapper
> +, writeShellScript

might be good to just sort this whole block
