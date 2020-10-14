From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: some tweaks to comments
Date: Wed, 14 Oct 2020 18:27:11 +0000
Message-ID: <100282.rc504885125@nixpkgs.nixlore.dev>
In-Reply-To: <100282.patch.a3f09f0056b5@nixpkgs.nixlore.dev>
References: <100282@nixpkgs.nixlore.dev> <100282.patch.a3f09f0056b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100282#discussion_r504885125
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
> @@ -44,7 +44,7 @@ function get_vsixpkg() {
>  EOF
>  }
>  
> -# See if can find our code binary somewhere.
> +# See if we can find our code binary somewhere.

```suggestion
# See if we can find our `code` binary somewhere.
```
