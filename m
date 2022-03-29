From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec: init at ???
Date: Tue, 29 Mar 2022 14:48:23 +0000
Message-ID: <165954.rc837570253@nixpkgs.nixlore.dev>
In-Reply-To: <165954.rc836427414@nixpkgs.nixlore.dev>
References: <165954@nixpkgs.nixlore.dev> <165954.rc836427414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165954#discussion_r837570253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/parsec/default.nix b/pkgs/applications/misc/parsec/default.nix
> @@ -0,0 +1,64 @@
> +{ stdenv
> +, lib
> +, buildFHSUserEnv
> +, parsecDrv ? null

Then this needs an explanation because right now the average person has absolutely no idea what is happening here.
