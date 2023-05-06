From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages.{triton,manta}: repackage using buildNpmPackage
Date: Sat, 06 May 2023 12:27:43 +0000
Message-ID: <230158.rc1186690218@nixpkgs.nixlore.dev>
In-Reply-To: <230158.rc1186389001@nixpkgs.nixlore.dev>
References: <230158@nixpkgs.nixlore.dev> <230158.rc1186389001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230158#discussion_r1186690218
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/manta/default.nix b/pkgs/tools/admin/manta/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    updateScript = ./update.sh;
> +  };
> +
> +  meta = with lib; {
> +    description = "Manta Client CLIs and Node.js SDK (https://www.tritondatacenter.com/triton/object-storage)";
> +    homepage = "https://github.com/TritonDataCenter/node-manta";
> +    license = licenses.mit;
> +    platforms = platforms.all;

Fixed, thanks.
