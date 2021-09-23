From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Fix several NixOS errors in Hydra evaluation
Date: Thu, 23 Sep 2021 01:25:22 +0000
Message-ID: <138918.rc714414928@nixpkgs.nixlore.dev>
In-Reply-To: <138918.rc713778473@nixpkgs.nixlore.dev>
References: <138918@nixpkgs.nixlore.dev> <138918.rc713778473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138918#discussion_r714414928
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postfixadmin.nix b/nixos/tests/postfixadmin.nix
> @@ -1,6 +1,6 @@
>  import ./make-test-python.nix ({ pkgs, ...} : {
>    name = "postfixadmin";
> -  meta = with pkgs.stdenv.lib.maintainers; {

@SuperSandro2000 #138918
