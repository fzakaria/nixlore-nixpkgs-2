From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libreoffice: add update script and 7.2.5 -> 7.3.3
Date: Wed, 25 May 2022 18:55:45 +0000
Message-ID: <174578.rc882014402@nixpkgs.nixlore.dev>
In-Reply-To: <174578.patch.8315cf274bf0@nixpkgs.nixlore.dev>
References: <174578@nixpkgs.nixlore.dev> <174578.patch.8315cf274bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174578#discussion_r882014402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/darwin/darwin.nix b/pkgs/applications/office/libreoffice/darwin/darwin.nix
> @@ -0,0 +1,84 @@
> [...]
> +    in
> +    writeScript "update-libreoffice.sh"
> +      ''
> +        #!/usr/bin/env nix-shell
> +        #!nix-shell -i bash -p common-updater-scripts
> +        set -o errexit
> +        set -o nounset
> +        set -o pipefail

```suggestion
        set -eou pipefail
```
short form
