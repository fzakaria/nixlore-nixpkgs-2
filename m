From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fsrx: init at 1.0.0
Date: Fri, 10 Jun 2022 17:08:14 +0000
Message-ID: <177065.rc894741932@nixpkgs.nixlore.dev>
In-Reply-To: <177065.patch.7678bf7d0452@nixpkgs.nixlore.dev>
References: <177065@nixpkgs.nixlore.dev> <177065.patch.7678bf7d0452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177065#discussion_r894741932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fsrx/default.nix b/pkgs/tools/misc/fsrx/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  cargoSha256 = "sha256-5h+ou9FLCG/WWMEQPsCTa1q+PovxUJs+6lzQ0L2bKIs=";
> +
> +  passthru = {
> +    updateScript = gitUpdater {
> +      inherit pname version;
> +      rev-prefix = "v";
> +    };

FYI this is not required for nix-update
