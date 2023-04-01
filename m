From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextflow: correcting #224242
Date: Sat, 01 Apr 2023 22:30:17 +0000
Message-ID: <224279.rc1155187970@nixpkgs.nixlore.dev>
In-Reply-To: <224279.patch.5f34a3008dc8@nixpkgs.nixlore.dev>
References: <224279@nixpkgs.nixlore.dev> <224279.patch.5f34a3008dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224279#discussion_r1155187970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -11,14 +11,13 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "nextflow";
>    version = "22.10.6";
>  
>    src = fetchurl {
>      url = "https://github.com/nextflow-io/nextflow/releases/download/v${version}/nextflow-${version}-all";
> +    # hash = "sha256-xxzeYsKxWRnzr0W6CD+yjoAXwCN/AbN5P4HhH1oftnrjY=";
>      hash = "sha256-zeYsKxWRnzr0W6CD+yjoAXwCN/AbN5P4HhH1oftnrjY=";

```suggestion
    hash = "sha256-zeYsKxWRnzr0W6CD+yjoAXwCN/AbN5P4HhH1oftnrjY=";
```
