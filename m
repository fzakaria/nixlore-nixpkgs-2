From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.4.4 -> 1.4.5
Date: Sat, 23 May 2020 02:58:23 +0000
Message-ID: <88609.rc429508022@nixpkgs.nixlore.dev>
In-Reply-To: <88609.patch.6eb2a765fca0@nixpkgs.nixlore.dev>
References: <88609@nixpkgs.nixlore.dev> <88609.patch.6eb2a765fca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88609#discussion_r429508022
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
> @@ -6,24 +6,20 @@
> [...]
>  
>    patches = [
> -    # From https://github.com/facebook/zstd/pull/1883
> -    (fetchpatch {
> -      url = "https://github.com/facebook/zstd/commit/106278e7e5fafaea3b7deb4147bdc8071562d2f0.diff";
> -      sha256 = "13z7id1qbc05cv1rmak7c8xrchp7jh1i623bq5pwcihg57wzcyr8";
> -    })
> +    ./fix-legacy-build.patch

Did the point release upgrade add the need for that patch?

A comment for purpose and whether there'll be intent/sense in upstreaming would be nice.
