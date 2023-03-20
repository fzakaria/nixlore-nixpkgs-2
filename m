From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: add update script
Date: Mon, 20 Mar 2023 12:17:56 +0000
Message-ID: <221694.rc1142028518@nixpkgs.nixlore.dev>
In-Reply-To: <221694.patch.36abb0e53b98@nixpkgs.nixlore.dev>
References: <221694@nixpkgs.nixlore.dev> <221694.patch.36abb0e53b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221694#discussion_r1142028518
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/default.nix b/pkgs/development/compilers/dart/default.nix
> @@ -8,34 +8,7 @@
>  # than the latest, because flutter might want
>  # another version
>  , version ? "2.19.3"

This should also be updated by the script. Otherwise, LGTM.
