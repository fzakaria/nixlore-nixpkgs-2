From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ignite: init at 0.9.0
Date: Thu, 22 Apr 2021 14:27:13 +0000
Message-ID: <119261.rc618453131@nixpkgs.nixlore.dev>
In-Reply-To: <119261.rc618043213@nixpkgs.nixlore.dev>
References: <119261@nixpkgs.nixlore.dev> <119261.rc618043213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119261#discussion_r618453131
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/ignite/default.nix b/pkgs/applications/virtualization/ignite/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +
> +buildGoModule rec{
> +  pname = "ignite";
> +  version = "0.9.0";
> +
> +  # Using fetchgit because ignite use git informations in its building.
> +  src = fetchgit {

Done! thanks!
