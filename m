From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercollider: fix Qt wrapping
Date: Tue, 23 Mar 2021 10:36:48 +0000
Message-ID: <117333.rc599451009@nixpkgs.nixlore.dev>
In-Reply-To: <117333.patch.06353a235faa@nixpkgs.nixlore.dev>
References: <117333@nixpkgs.nixlore.dev> <117333.patch.06353a235faa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117333#discussion_r599451009
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
> @@ -33,11 +33,17 @@ stdenv.mkDerivation rec {
>  
>    dontWrapQtApps = true;

Would it also work to simply remove this, and don't have a `postFixup` phase?
