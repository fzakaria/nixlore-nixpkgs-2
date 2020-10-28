From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] among-sus: init at 2020-10-22
Date: Wed, 28 Oct 2020 19:07:50 +0000
Message-ID: <101384.rc513694968@nixpkgs.nixlore.dev>
In-Reply-To: <101384.rc513409775@nixpkgs.nixlore.dev>
References: <101384@nixpkgs.nixlore.dev> <101384.rc513409775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101384#discussion_r513694968
X-GitHub-Login: SuperSandro2000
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

I think it would be nice to have. We don't necessarily need it.
It would save us from domain typos.
