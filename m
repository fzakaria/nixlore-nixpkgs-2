From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] among-sus: init at 2020-10-22
Date: Fri, 30 Oct 2020 20:21:09 +0000
Message-ID: <101384.rc515356631@nixpkgs.nixlore.dev>
In-Reply-To: <101384.rc510519152@nixpkgs.nixlore.dev>
References: <101384@nixpkgs.nixlore.dev> <101384.rc510519152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101384#discussion_r515356631
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/among-sus/default.nix b/pkgs/games/among-sus/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchgit, port ? "1234" }:
> +
> +stdenv.mkDerivation {
> +  pname = "among-sus";

https://logs.nix.samueldr.com/nixos-dev/2020-10-30#1604088469-1604089015; leaving as is after discussion in #nixos-dev
