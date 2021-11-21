From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nux: init at 0.1.4
Date: Sun, 21 Nov 2021 01:06:39 +0000
Message-ID: <146820.rc753732450@nixpkgs.nixlore.dev>
In-Reply-To: <146820.patch.dbb771467132@nixpkgs.nixlore.dev>
References: <146820@nixpkgs.nixlore.dev> <146820.patch.dbb771467132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146820#discussion_r753732450
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nux/default.nix b/pkgs/tools/misc/nux/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    installShellCompletion $releaseDir/build/nux-*/out/nux.{bash,fish}
> +    installShellCompletion $releaseDir/build/nux-*/out/_nux
> +
> +  '';
> +  nativeBuildInputs = [ asciidoctor installShellFiles ];
> +  buildInputs = [pkg-config];
> +
> +  meta = with lib; {

You need to add yourself as a maintainer. You can do this by editing maintainers/maintainers.nix in a separate commit: `maintainers: add <name>`. And then filling out the meta.maintainers attribute with your newly created maintainer attr-name.
