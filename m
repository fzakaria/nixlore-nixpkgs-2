From: "dbueno" <dbueno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: fix commands following extraPostFetch
Date: Sun, 10 Jan 2021 00:23:25 +0000
Message-ID: <108887.rc554489926@nixpkgs.nixlore.dev>
In-Reply-To: <108887.rc554485077@nixpkgs.nixlore.dev>
References: <108887@nixpkgs.nixlore.dev> <108887.rc554485077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108887#discussion_r554489926
X-GitHub-Login: dbueno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -45,7 +45,6 @@
>      '' else ''
>        mv "$unpackDir" "$out"
>      '')
> -    + extraPostFetch
>      # Remove write permissions for files unpacked with write bits set

Changed.
