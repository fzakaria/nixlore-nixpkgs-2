From: "tanneberger" <tanneberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wander: init at 0.4.1
Date: Mon, 11 Jul 2022 21:52:38 +0000
Message-ID: <181030.rc918379164@nixpkgs.nixlore.dev>
In-Reply-To: <181030.rc918287997@nixpkgs.nixlore.dev>
References: <181030@nixpkgs.nixlore.dev> <181030.rc918287997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181030#discussion_r918379164
X-GitHub-Login: tanneberger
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

considering we want to use nomad at some point for our infrastructure I would say yes.
