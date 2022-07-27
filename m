From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc: init at 2.4.1
Date: Wed, 27 Jul 2022 20:20:29 +0000
Message-ID: <173681.rc931546858@nixpkgs.nixlore.dev>
In-Reply-To: <173681.patch.6ac3297217ab@nixpkgs.nixlore.dev>
References: <173681@nixpkgs.nixlore.dev> <173681.patch.6ac3297217ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173681#discussion_r931546858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  '';
> +
> +  tags = [ "containers_image_openpgp" ];
> +
> +  ldflags = [
> +    "-X github.com/code-ready/crc/pkg/crc/version.crcVersion=${version}"
> +    "-X github.com/code-ready/crc/pkg/crc/version.bundleVersion=4.10.22"
> +    "-X github.com/code-ready/crc/pkg/crc/version.podmanVersion=4.1.0"

Can we update this automatically with an update script?
