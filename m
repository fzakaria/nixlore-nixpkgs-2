From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pycom-fwtool: init at 1.16.5
Date: Thu, 24 Oct 2024 06:24:39 +0000
Message-ID: <184051.rc1814336242@nixpkgs.nixlore.dev>
In-Reply-To: <184051.patch.772487c0dd1b@nixpkgs.nixlore.dev>
References: <184051@nixpkgs.nixlore.dev> <184051.patch.772487c0dd1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184051#discussion_r1814336242
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pycom-fwtool/default.nix b/pkgs/tools/admin/pycom-fwtool/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    ln -s ${env}/bin/* $out/bin/pycom-fwtool
> +    ln -s ${pycom-fwtool-unwrapped}/bin/pycom-fwtool-cli $out/bin/pycom-fwtool-cli
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://software.pycom.io/";

This redirects to another page
