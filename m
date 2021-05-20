From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boundary: 0.2.1 -> 0.2.2
Date: Thu, 20 May 2021 10:26:14 +0000
Message-ID: <123781.rc635974320@nixpkgs.nixlore.dev>
In-Reply-To: <123781.patch.2f2e8a0009e7@nixpkgs.nixlore.dev>
References: <123781@nixpkgs.nixlore.dev> <123781.patch.2f2e8a0009e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123781#discussion_r635974320
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/boundary/default.nix b/pkgs/tools/networking/boundary/default.nix
> @@ -18,9 +18,9 @@ stdenv.mkDerivation rec {
>        };
>      in
>      fetchsrc version {

This doesn't have to be a function, because it is only invoked for one `version` and one `sha256` argument.
