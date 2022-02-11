From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blocky: init
Date: Fri, 11 Feb 2022 02:40:45 +0000
Message-ID: <156763.rc804320725@nixpkgs.nixlore.dev>
In-Reply-To: <156763.patch.6532d3417ea2@nixpkgs.nixlore.dev>
References: <156763@nixpkgs.nixlore.dev> <156763.patch.6532d3417ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156763#discussion_r804320725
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

I think a single machine is fine. You can drop this one.
