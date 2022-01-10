From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad-pack: init at nightly
Date: Mon, 10 Jan 2022 20:36:44 +0000
Message-ID: <154319.rc781529932@nixpkgs.nixlore.dev>
In-Reply-To: <154319.patch.a0832a117a65@nixpkgs.nixlore.dev>
References: <154319@nixpkgs.nixlore.dev> <154319.patch.a0832a117a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154319#discussion_r781529932
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad-pack/default.nix b/pkgs/applications/networking/cluster/nomad-pack/default.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, fetchFromGitHub
> +, buildGoModule
> +}:
> +
> +buildGoModule rec {
> +  pname = "nomad-pack";
> +  version = "nightly";

I had a question about this though, they change the "nightly" tag to most recent commit, would this affect nix packaging if the "version" changes its ref?
