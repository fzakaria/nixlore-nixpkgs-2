From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellhub-agent: Add service and package expressions
Date: Sat, 26 Dec 2020 03:16:51 +0000
Message-ID: <104419.rc548936841@nixpkgs.nixlore.dev>
In-Reply-To: <104419.rc548935321@nixpkgs.nixlore.dev>
References: <104419@nixpkgs.nixlore.dev> <104419.rc548935321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104419#discussion_r548936841
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/shellhub-agent/default.nix b/pkgs/applications/networking/shellhub-agent/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "shellhub-agent";
> +  version = "0.4.2";
> +

Done.
