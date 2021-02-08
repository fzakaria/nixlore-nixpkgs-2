From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixops: Fix build by disabling the libvirt backend
Date: Mon, 08 Feb 2021 17:15:09 +0000
Message-ID: <112407.rc572220994@nixpkgs.nixlore.dev>
In-Reply-To: <112407.rc572198992@nixpkgs.nixlore.dev>
References: <112407@nixpkgs.nixlore.dev> <112407.rc572198992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112407#discussion_r572220994
X-GitHub-Login: flokli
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

This hasn't changed from `generic.nix`.
