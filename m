From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatfiles: init at 2020-06-16
Date: Tue, 16 Jun 2020 10:57:48 +0000
Message-ID: <90583.rc440764311@nixpkgs.nixlore.dev>
In-Reply-To: <90583.patch.25559f601b85@nixpkgs.nixlore.dev>
References: <90583@nixpkgs.nixlore.dev> <90583.patch.25559f601b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90583#discussion_r440764311
X-GitHub-Login: mmahut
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

If this has no release, please use `unstable` flag.
