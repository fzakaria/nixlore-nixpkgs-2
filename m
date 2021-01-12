From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reenable working clfswm
Date: Tue, 12 Jan 2021 07:41:17 +0000
Message-ID: <109066.rc555566888@nixpkgs.nixlore.dev>
In-Reply-To: <109066.patch.02f9353c9051@nixpkgs.nixlore.dev>
References: <109066@nixpkgs.nixlore.dev> <109066.patch.02f9353c9051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109066#discussion_r555566888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/clfswm.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/clfswm.nix
> @@ -0,0 +1,25 @@
> +args @ { fetchurl, ... }:
> +rec {
> +  baseName = ''clfswm'';
> +  version = ''20161204-git'';
> +
> +  description = ''CLFSWM: Fullscreen Window Manager'';

```suggestion
  baseName = "clfswm";
  version = "20161204-git";

  description = "CLFSWM: Fullscreen Window Manager";
```
