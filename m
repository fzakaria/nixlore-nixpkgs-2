From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] neo4j: 3.5.14 -> 4.3.3
Date: Thu, 02 Sep 2021 10:19:42 +0000
Message-ID: <136300.rc700949755@nixpkgs.nixlore.dev>
In-Reply-To: <136300.patch.690117e47e16@nixpkgs.nixlore.dev>
References: <136300@nixpkgs.nixlore.dev> <136300.patch.690117e47e16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136300#discussion_r700949755
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/neo4j.nix b/nixos/tests/neo4j.nix
> @@ -2,19 +2,25 @@ import ./make-test-python.nix {
> [...]
>    nodes = {
> -    master =
> +    server =
>        { ... }:
>  
>        {
> +	virtualisation.memorySize = 4096;
> +	virtualisation.diskSize = 1024;

The CI suggested that you shouldn't use TABs here for indent.
