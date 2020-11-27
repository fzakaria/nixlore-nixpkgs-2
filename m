From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-exts/ms-dotnettools-csharp: Init at 1.23.2
Date: Fri, 27 Nov 2020 01:47:05 +0000
Message-ID: <100181.rc531322915@nixpkgs.nixlore.dev>
In-Reply-To: <100181.patch.3752605627e1@nixpkgs.nixlore.dev>
References: <100181@nixpkgs.nixlore.dev> <100181.patch.3752605627e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100181#discussion_r531322915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/ms-dotnettools-csharp/update-bin-srcs-lib.sh b/pkgs/misc/vscode-extensions/ms-dotnettools-csharp/update-bin-srcs-lib.sh
> @@ -0,0 +1,159 @@
> [...]
> +  zipShaWStorePath="$(prefetchExtensionZip "$publisher" "$name" "$version")"
> +
> +  declare zipStorePath
> +  zipStorePath="$(echo "$zipShaWStorePath" | tail -n1)"
> +  1>&2 echo "zipStorePath='$zipStorePath'"
> +
> +  function rm_tmpdir() {
> +    # 1>&2 echo "Removing \`tmpDir='$tmpDir'\`"

```suggestion
```
