From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-exts/ms-dotnettools-csharp: Init at 1.23.2
Date: Wed, 24 Feb 2021 23:26:09 +0000
Message-ID: <100181.rc582378863@nixpkgs.nixlore.dev>
In-Reply-To: <100181.patch.3752605627e1@nixpkgs.nixlore.dev>
References: <100181@nixpkgs.nixlore.dev> <100181.patch.3752605627e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100181#discussion_r582378863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/ms-dotnettools-csharp/default.nix b/pkgs/misc/vscode-extensions/ms-dotnettools-csharp/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +    unzip_to "${razor.bin-src}" "$razor_dir"
> +    chmod a+x "$razor_dir/rzls"
> +    touch "$razor_dir/install.Lock"
> +    patchelf_common "$razor_dir/rzls"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    license = licenses.mit;

description is missing.
