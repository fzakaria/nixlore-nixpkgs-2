From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixops: Fix build by disabling the libvirt backend
Date: Tue, 09 Feb 2021 10:35:22 +0000
Message-ID: <112407.rc572771367@nixpkgs.nixlore.dev>
In-Reply-To: <112407.rc572198992@nixpkgs.nixlore.dev>
References: <112407@nixpkgs.nixlore.dev> <112407.rc572198992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112407#discussion_r572771367
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nixops/default.nix b/pkgs/tools/package-management/nixops/default.nix
> @@ -1,16 +1,70 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/NixOS/nixops";
> +    description = "NixOS cloud provisioning and deployment tool";
> +    maintainers = with lib.maintainers; [ aminechikhaoui eelco rob domenkozar ];
> +    platforms = lib.platforms.unix;
> +    license = lib.licenses.lgpl3;

@SuperSandro2000 I find these kind of comments incredibly annoying. We don't want build fixes to be kept open while nitpicking over unrelated issues.

This particular suggestion probably belongs in it's own treewide PR and/or tracking issue.

Please don't make contributing more of a hassle than it already is.
