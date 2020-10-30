From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] among-sus: init at 2020-10-22
Date: Fri, 30 Oct 2020 20:21:51 +0000
Message-ID: <101384.rc515356918@nixpkgs.nixlore.dev>
In-Reply-To: <101384.rc513409775@nixpkgs.nixlore.dev>
References: <101384@nixpkgs.nixlore.dev> <101384.rc513409775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101384#discussion_r515356918
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/among-sus/default.nix b/pkgs/games/among-sus/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchgit, port ? "1234" }:
> +
> +stdenv.mkDerivation {
> +  pname = "among-sus-unstable";
> +  version = "2020-10-22";
> +
> +  src = fetchgit {

Open a issue + PR for this, would be cool
