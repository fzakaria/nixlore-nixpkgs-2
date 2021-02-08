From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixops: Fix build by disabling the libvirt backend
Date: Mon, 08 Feb 2021 17:55:37 +0000
Message-ID: <112407.rc572251239@nixpkgs.nixlore.dev>
In-Reply-To: <112407.rc572198992@nixpkgs.nixlore.dev>
References: <112407@nixpkgs.nixlore.dev> <112407.rc572198992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112407#discussion_r572251239
X-GitHub-Login: SuperSandro2000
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

If we don't do these drive by cleanups we never deprecate the old licenses.
