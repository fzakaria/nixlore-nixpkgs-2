From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Fix several NixOS errors in Hydra evaluation
Date: Wed, 22 Sep 2021 09:51:12 +0000
Message-ID: <138918.rc713779740@nixpkgs.nixlore.dev>
In-Reply-To: <138918.rc713778473@nixpkgs.nixlore.dev>
References: <138918@nixpkgs.nixlore.dev> <138918.rc713778473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138918#discussion_r713779740
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postfixadmin.nix b/nixos/tests/postfixadmin.nix
> @@ -1,6 +1,6 @@
>  import ./make-test-python.nix ({ pkgs, ...} : {
>    name = "postfixadmin";
> -  meta = with pkgs.stdenv.lib.maintainers; {

Same, It must have been added after the treewide PRs, but I haven't checked.
