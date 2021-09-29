From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Wed, 29 Sep 2021 13:56:01 +0000
Message-ID: <139887.rc718541563@nixpkgs.nixlore.dev>
In-Reply-To: <139887.patch.a2fa0691038f@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev> <139887.patch.a2fa0691038f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r718541563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -1,115 +1,183 @@
> [...]
> +      --replace 'SOCI_LIBRARY_DIR "/usr/lib"' 'SOCI_LIBRARY_DIR "${soci}/lib"'
> +
> +    substituteInPlace src/gwt/build.xml \
> +      --replace '/usr/bin/node' '${nodejs}/bin/node'
> +
> +    #substituteInPlace src/gwt/panmirror/src/editor/fuse.js \
> +    #  --replace 'return FuseBox.init({' 'return FuseBox.init({cache: false,'
> +

```suggestion
```
