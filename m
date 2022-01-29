From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadm: use resholvePackage
Date: Sat, 29 Jan 2022 01:31:20 +0000
Message-ID: <154190.rc794979308@nixpkgs.nixlore.dev>
In-Reply-To: <154190.rc794974438@nixpkgs.nixlore.dev>
References: <154190@nixpkgs.nixlore.dev> <154190.rc794974438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154190#discussion_r794979308
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/yadm/default.nix b/pkgs/applications/version-management/yadm/default.nix
> @@ -31,6 +56,72 @@ stdenv.mkDerivation rec {
> [...]
> +        "exec" = [ "$YADM_BOOTSTRAP" ]; # yadm bootstrap script
> +
> +        # not in nixpkgs
> +        "$ENVTPL_PROGRAM" = true;
> +        "$LSB_RELEASE_PROGRAM" = true;
> +      };
> +      /*
> +      TODO: these should be dropped as fast as they can be dealt

Probably should have said "as soon as", but not inclined to make ofborg re-run these unless I make some other change here.
