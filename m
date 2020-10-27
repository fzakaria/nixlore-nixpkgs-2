From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.cloudfoundry: init at 0.12.4
Date: Tue, 27 Oct 2020 16:31:43 +0000
Message-ID: <99960.rc512845513@nixpkgs.nixlore.dev>
In-Reply-To: <99960.patch.43dcab8015af@nixpkgs.nixlore.dev>
References: <99960@nixpkgs.nixlore.dev> <99960.patch.43dcab8015af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99960#discussion_r512845513
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/cloudfoundry/default.nix b/pkgs/applications/networking/cluster/terraform-providers/cloudfoundry/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "terraform-provider-cloudfoundry";
> +  version = "0.12.4";

Could we update to `0.12.6` :bow:
