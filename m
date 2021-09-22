From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Fix several NixOS errors in Hydra evaluation
Date: Wed, 22 Sep 2021 09:49:48 +0000
Message-ID: <138918.rc713778473@nixpkgs.nixlore.dev>
In-Reply-To: <138918.patch.5b4f8afae40c@nixpkgs.nixlore.dev>
References: <138918@nixpkgs.nixlore.dev> <138918.patch.5b4f8afae40c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138918#discussion_r713778473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postfixadmin.nix b/nixos/tests/postfixadmin.nix
> @@ -1,6 +1,6 @@
>  import ./make-test-python.nix ({ pkgs, ...} : {
>    name = "postfixadmin";
> -  meta = with pkgs.stdenv.lib.maintainers; {

@siraben Not sure how we missed that.
