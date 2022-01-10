From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wg-netmanager: init at 0.2.8
Date: Mon, 10 Jan 2022 22:30:08 +0000
Message-ID: <154305.rc781623418@nixpkgs.nixlore.dev>
In-Reply-To: <154305.patch.ce03c72b1f6e@nixpkgs.nixlore.dev>
References: <154305@nixpkgs.nixlore.dev> <154305.patch.ce03c72b1f6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154305#discussion_r781623418
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wg-netmanager/default.nix b/pkgs/tools/networking/wg-netmanager/default.nix
> @@ -0,0 +1,40 @@
> +# Test compilation/test with:
> +#   nix build -f ~/src/nixpkgs wg-netmanager
> +#
> +# Test execution with:
> +#   nix-env -f ~/src/nixpkgs -iA wg-netmanager

This is not needed...
