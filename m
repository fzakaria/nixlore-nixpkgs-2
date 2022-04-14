From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Thu, 14 Apr 2022 05:31:58 +0000
Message-ID: <168413.rc850095953@nixpkgs.nixlore.dev>
In-Reply-To: <168413.patch.97c43828fb7e@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev> <168413.patch.97c43828fb7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#discussion_r850095953
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -409,7 +409,7 @@ in
>          # Simple executable tools
>          concatMap (p: [ (getBin p) (getLib p) ]) [
>              gzip bzip2 xz bash binutils.bintools coreutils diffutils findutils
> -            gawk gnumake gnused gnutar gnugrep gnupatch patchelf ed
> +            gawk gnumake gnused gnutar gnugrep gnupatch patchelf ed file

Did you check that file doesn't reference any bootstrap files?
