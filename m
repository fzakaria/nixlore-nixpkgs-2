From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wander: init at 0.4.1
Date: Mon, 11 Jul 2022 23:46:08 +0000
Message-ID: <181030.rc918431356@nixpkgs.nixlore.dev>
In-Reply-To: <181030.rc918287997@nixpkgs.nixlore.dev>
References: <181030@nixpkgs.nixlore.dev> <181030.rc918287997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181030#discussion_r918431356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/wander/default.nix b/pkgs/tools/admin/wander/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  vendorSha256 = "sha256-gWQ8GbtghhCRq6tOU6qmWBuponmfUkUDAk3+dPtmMiE=";
> +
> +  meta = with lib; {
> +    description = "Terminal app/TUI for HashiCorp Nomad";
> +    license = licenses.mit;
> +    homepage = "https://github.com/robinovitch61/wander";
> +    maintainers = teams.c3d2.members;

> has everyone on this team agreed to be a maintainer for this?

The c3d2 team is for the hackspace with the same name and collects all software we package for our infrastructure. Before the team was created we kept packages under several different personal accounts which made it harder to keep track what we need to maintain collectively. It's fine for me (and probably the others) to add new packages that are/will be used in our infrastructure and I don't think we need the approval of each person in the team each time a new package is added.
