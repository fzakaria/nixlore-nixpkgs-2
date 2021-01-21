From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjson: init at 1.7.14
Date: Thu, 21 Jan 2021 17:02:29 +0000
Message-ID: <107169.rc562045532@nixpkgs.nixlore.dev>
In-Reply-To: <107169.rc561058311@nixpkgs.nixlore.dev>
References: <107169@nixpkgs.nixlore.dev> <107169.rc561058311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107169#discussion_r562045532
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cjson/default.nix b/pkgs/development/libraries/cjson/default.nix
> @@ -0,0 +1,23 @@
> +{stdenv, fetchFromGitHub, cmake}:

How does this work if the derivation uses `stdenv.mkDerivation`?
