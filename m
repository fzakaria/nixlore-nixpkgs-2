From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatfiles: init at 2020-06-16
Date: Tue, 16 Jun 2020 10:59:48 +0000
Message-ID: <90583.rc440765388@nixpkgs.nixlore.dev>
In-Reply-To: <90583.rc440764311@nixpkgs.nixlore.dev>
References: <90583@nixpkgs.nixlore.dev> <90583.rc440764311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90583#discussion_r440765388
X-GitHub-Login: matthiasbeyer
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

What `unstable` flag? You mean `version = "unstable-2020-06-16";`?
