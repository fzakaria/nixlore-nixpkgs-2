From: "dr460nf1r3" <dr460nf1r3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweet-nova: init at unstable-2023-04-02
Date: Sat, 08 Apr 2023 15:18:34 +0000
Message-ID: <225161.rc1161124109@nixpkgs.nixlore.dev>
In-Reply-To: <225161.rc1161117246@nixpkgs.nixlore.dev>
References: <225161@nixpkgs.nixlore.dev> <225161.rc1161117246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225161#discussion_r1161124109
X-GitHub-Login: dr460nf1r3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/sweet-nova/default.nix b/pkgs/data/themes/sweet-nova/default.nix
> @@ -0,0 +1,63 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +, gitUpdater
> +,
> +}:
> +stdenv.mkDerivation rec {

You removed the `rec`, without it I wasn't able to set sourceRoot though. Is it fine the way I updated it?
