From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mblaze: fix mcom to use file utility.
Date: Sun, 21 Mar 2021 03:17:45 +0000
Message-ID: <94881.rc598213404@nixpkgs.nixlore.dev>
In-Reply-To: <94881.patch.1e777e5ef02c@nixpkgs.nixlore.dev>
References: <94881@nixpkgs.nixlore.dev> <94881.patch.1e777e5ef02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94881#discussion_r598213404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mblaze/default.nix b/pkgs/applications/networking/mailreaders/mblaze/default.nix
> @@ -1,10 +1,12 @@
> -{ stdenv, lib, fetchFromGitHub, installShellFiles, libiconv, ruby ? null }:
> +{ coreutils, fetchFromGitHub, fetchpatch, file, gawk, gnugrep, gnused
> +, installShellFiles, less, lib, libiconv, makeWrapper, nano, stdenv, ruby ? null

```suggestion
, installShellFiles, less, lib, libiconv, makeWrapper, nano, stdenv, ruby
```
