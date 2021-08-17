From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disfetch: cleanup
Date: Tue, 17 Aug 2021 22:33:33 +0000
Message-ID: <134536.rc690768125@nixpkgs.nixlore.dev>
In-Reply-To: <134536.rc690753703@nixpkgs.nixlore.dev>
References: <134536@nixpkgs.nixlore.dev> <134536.rc690753703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134536#discussion_r690768125
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/disfetch/default.nix b/pkgs/tools/misc/disfetch/default.nix
> @@ -1,6 +1,4 @@
> -{ stdenv
> -, lib
> -, fetchFromGitHub }:
> +{ stdenv, lib, fetchFromGitHub }:

yeah but why not
