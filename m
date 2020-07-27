From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add matrix corporal
Date: Mon, 27 Jul 2020 00:21:29 +0000
Message-ID: <93777.rc460592851@nixpkgs.nixlore.dev>
In-Reply-To: <93777.rc460580639@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev> <93777.rc460580639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777#discussion_r460592851
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-corporal/default.nix b/pkgs/servers/matrix-corporal/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  vendorSha256 = "1fghbl0b418ld5szjafbiz3vp773skc0l6kaif5c2vsh2ivgr6hl";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/devture/matrix-corporal";
> +    description = "Reconciliator and gateway for a managed Matrix server";
> +    maintainers = [ teams.matrix.members ];

This is fairly widely used in corporate deployments together with ma1sd, afaik but copy that. Kind of strange to have a "matrix" group that only maintains synapse though :see_no_evil:
