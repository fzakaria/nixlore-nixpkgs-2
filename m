From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zchunk: fix build on darwin
Date: Thu, 14 Jul 2022 22:09:34 +0000
Message-ID: <181511.rc921616164@nixpkgs.nixlore.dev>
In-Reply-To: <181511.patch.3ad87b453730@nixpkgs.nixlore.dev>
References: <181511@nixpkgs.nixlore.dev> <181511.patch.3ad87b453730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181511#discussion_r921616164
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zchunk/default.nix b/pkgs/development/libraries/zchunk/default.nix
> @@ -1,6 +1,7 @@
>  { lib
>  , stdenv
>  , fetchFromGitHub
> +, fetchpatch

No longer required now that the patch is checked in
