From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] qemu: patch CVE-2020-1711
Date: Fri, 03 Jul 2020 10:35:06 +0000
Message-ID: <91093.rc449512730@nixpkgs.nixlore.dev>
In-Reply-To: <91093.rc446605009@nixpkgs.nixlore.dev>
References: <91093@nixpkgs.nixlore.dev> <91093.rc446605009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91093#discussion_r449512730
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -84,6 +84,11 @@ stdenv.mkDerivation rec {
>        stripLen = 1;
>        extraPrefix = "slirp/";
>      })
> +    (fetchpatch {

Oops, overlooked your comment. Patch will be obsolete in 4.2.1, just FTR.
