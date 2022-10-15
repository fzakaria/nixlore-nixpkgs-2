From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] huggle: init at 3.4.10
Date: Sat, 15 Oct 2022 14:16:06 +0000
Message-ID: <194946.rc996312191@nixpkgs.nixlore.dev>
In-Reply-To: <194946.patch.075649e87cf4@nixpkgs.nixlore.dev>
References: <194946@nixpkgs.nixlore.dev> <194946.patch.075649e87cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194946#discussion_r996312191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/huggle/default.nix b/pkgs/applications/misc/huggle/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +    cp -R ${libirc}/* ./src/3rd/libirc/
> +    cp -R ${enwiki}/* ./src/extensions/enwiki/
> +    cp -R ${extension-flow}/* ./src/extensions/extension-flow/
> +    cp -R ${extension-mass-delete}/* ./src/extensions/extension-mass-delete/
> +    cp -R ${extension-scoring}/* ./src/extensions/extension-scoring/
> +    cp -R ${extension-splitter-helper}/* ./src/extensions/extension-splitter-helper/
> +    cp -R ${extension-thanks}/* ./src/extensions/extension-thanks/
> +    cp -R ${mass-delivery}/* ./src/extensions/mass-delivery/

This can be removed when fetching submodules
