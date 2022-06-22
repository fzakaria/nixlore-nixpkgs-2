From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cve-bin-tool: 3.0 -> 3.1.1
Date: Wed, 22 Jun 2022 12:45:27 +0000
Message-ID: <178406.rc903696844@nixpkgs.nixlore.dev>
In-Reply-To: <178406.patch.d76ec3bf39a4@nixpkgs.nixlore.dev>
References: <178406@nixpkgs.nixlore.dev> <178406.patch.d76ec3bf39a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178406#discussion_r903696844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
> @@ -75,10 +71,15 @@ buildPythonApplication rec {
>      "cve_bin_tool"
>    ];
>  
> +  # required until https://github.com/intel/cve-bin-tool/pull/1665 is merged
> +  prePatch = ''

```suggestion
  postPatch = ''
```
