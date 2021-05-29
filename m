From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virt-manager: fix missing cdrtools
Date: Sat, 29 May 2021 00:30:29 +0000
Message-ID: <124408.rc641863945@nixpkgs.nixlore.dev>
In-Reply-To: <124408.patch.902ce1df42ad@nixpkgs.nixlore.dev>
References: <124408@nixpkgs.nixlore.dev> <124408.patch.902ce1df42ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124408#discussion_r641863945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
> @@ -34,7 +34,7 @@ python3Packages.buildPythonApplication rec {
>  
>    propagatedBuildInputs = with python3Packages;
>      [
> -      pygobject3 ipaddress libvirt libxml2 requests
> +      pygobject3 ipaddress libvirt libxml2 requests cdrtools
>      ];

```suggestion
    pygobject3 ipaddress libvirt libxml2 requests cdrtools
  ];
```
