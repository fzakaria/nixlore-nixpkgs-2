From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-exts/ms-dotnettools-csharp: Init at 1.23.2
Date: Wed, 03 Mar 2021 16:45:12 +0000
Message-ID: <100181.rc586581401@nixpkgs.nixlore.dev>
In-Reply-To: <100181.rc582378863@nixpkgs.nixlore.dev>
References: <100181@nixpkgs.nixlore.dev> <100181.rc582378863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100181#discussion_r586581401
X-GitHub-Login: jraygauthier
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

Done
