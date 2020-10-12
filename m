From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ft2-clone: add a test
Date: Mon, 12 Oct 2020 09:05:46 +0000
Message-ID: <94187.rc503147993@nixpkgs.nixlore.dev>
In-Reply-To: <94187.patch.e158d1961823@nixpkgs.nixlore.dev>
References: <94187@nixpkgs.nixlore.dev> <94187.patch.e158d1961823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94187#discussion_r503147993
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ft2-clone.nix b/nixos/tests/ft2-clone.nix
> @@ -0,0 +1,35 @@
> +import ./make-test-python.nix ({ pkgs, ... }: {
> +  name = "ft2-clone";
> +  meta = with pkgs.lib.maintainers; {

One small remark: I think it would be better to limit the `with` expression to a smaller scope, i.e. only to the `maintainers` entry.
