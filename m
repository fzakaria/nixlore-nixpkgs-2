From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 14.4.2 -> 14.5.0
Date: Mon, 29 Nov 2021 20:28:36 +0000
Message-ID: <147848.rc758711466@nixpkgs.nixlore.dev>
In-Reply-To: <147848.patch.f146c9295530@nixpkgs.nixlore.dev>
References: <147848@nixpkgs.nixlore.dev> <147848.patch.f146c9295530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147848#discussion_r758711466
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
> @@ -4,6 +4,18 @@
>  , libgit2, openssl, zlib, pcre, http-parser }:
>  
>  let
> +  # git2go 32.0.5 does not support libgit2 1.2.0 or 1.3.0.

Is there a source why this is the case? If so maybe add it as comment there
