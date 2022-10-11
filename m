From: "rraval" <rraval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-nomad: init at 0.6.0
Date: Tue, 11 Oct 2022 17:39:34 +0000
Message-ID: <195389.rc992614332@nixpkgs.nixlore.dev>
In-Reply-To: <195389.rc991727567@nixpkgs.nixlore.dev>
References: <195389@nixpkgs.nixlore.dev> <195389.rc991727567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195389#discussion_r992614332
X-GitHub-Login: rraval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-nomad/default.nix b/pkgs/applications/version-management/git-and-tools/git-nomad/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  cargoHash = "sha256-ULcdJRla1JwI0y6ngW9xQXjNw2wO48HuAczsNIsJJK0=";
> +
> +  meta = with lib; {
> +    description = "Synchronize work-in-progress git branches in a light weight fashion";
> +    homepage = "https://github.com/rraval/git-nomad";
> +    license = licenses.mit;
> +    platforms = platforms.all;

Thank you for the review.
