From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Disk quota module
Date: Wed, 13 Apr 2022 18:42:42 +0000
Message-ID: <166575.rc849788583@nixpkgs.nixlore.dev>
In-Reply-To: <166575.rc849733496@nixpkgs.nixlore.dev>
References: <166575@nixpkgs.nixlore.dev> <166575.rc849733496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166575#discussion_r849788583
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/quotas.nix b/nixos/tests/quotas.nix
> @@ -0,0 +1,58 @@
> +import ./make-test-python.nix ({pkgs, ... }:
> +{ 
> +  name = "quotas";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ zupo ];

Huh, where did I sign up for this? :)

It's not realistic that I'll be able to maintain it. Maybe @karantan?
