From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools.runInLinuxVM: create fd symlinks in /dev
Date: Sat, 11 Dec 2021 16:40:15 +0000
Message-ID: <149493.rc767171211@nixpkgs.nixlore.dev>
In-Reply-To: <149493.rc764964761@nixpkgs.nixlore.dev>
References: <149493@nixpkgs.nixlore.dev> <149493.rc764964761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149493#discussion_r767171211
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -90,6 +90,10 @@ rec {
>      done
>  
>      mount -t devtmpfs devtmpfs /dev
> +    ln -s /proc/self/fd /dev/fd

These are all available.
