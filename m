From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kn: init at 0.26.0
Date: Sun, 17 Oct 2021 01:12:32 +0000
Message-ID: <141928.rc730334969@nixpkgs.nixlore.dev>
In-Reply-To: <141928.rc730334201@nixpkgs.nixlore.dev>
References: <141928@nixpkgs.nixlore.dev> <141928.rc730334201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141928#discussion_r730334969
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kn/default.nix b/pkgs/applications/networking/cluster/kn/default.nix
> @@ -0,0 +1,47 @@
> +{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
> +
> +buildGoModule rec {
> +  pname = "kn";
> +  version = "0.26.0";
> +
> +  # When updating, change the commit underneath
> +  commit = "61b8a754149a1442fd76a32e98e45dbce2d09b78";

Not really, I just like to have a good version output :)
