From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blocky: init
Date: Tue, 15 Feb 2022 01:23:50 +0000
Message-ID: <156763.rc806371808@nixpkgs.nixlore.dev>
In-Reply-To: <156763.rc804320725@nixpkgs.nixlore.dev>
References: <156763@nixpkgs.nixlore.dev> <156763.rc804320725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156763#discussion_r806371808
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/blocky.nix b/nixos/tests/blocky.nix
> @@ -0,0 +1,54 @@
> +import ./make-test-python.nix {
> +  name = "blocky";
> +
> +  nodes = {
> +    minimalConf = { ... }: {

Again, I think you should drop this additional machine. It is entirely redundant to `biggerConf`.
