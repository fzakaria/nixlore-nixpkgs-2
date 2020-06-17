From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatfiles: init at 2020-06-16
Date: Wed, 17 Jun 2020 21:51:21 +0000
Message-ID: <90583.rc441854548@nixpkgs.nixlore.dev>
In-Reply-To: <90583.rc440764311@nixpkgs.nixlore.dev>
References: <90583@nixpkgs.nixlore.dev> <90583.rc440764311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90583#discussion_r441854548
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/whatfiles/default.nix b/pkgs/tools/misc/whatfiles/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, makeWrapper}:
> +
> +stdenv.mkDerivation {
> +  pname = "whatfiles";
> +  version = "2020-06-16";

Please set `pname` to `whatfiles-unstable` and simply use the date as `version`. See also #68518.
