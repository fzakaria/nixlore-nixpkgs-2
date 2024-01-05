From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Fri, 05 Jan 2024 12:31:20 +0000
Message-ID: <259629.rc1442818557@nixpkgs.nixlore.dev>
In-Reply-To: <259629.patch.8b712406e6e7@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev> <259629.patch.8b712406e6e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#discussion_r1442818557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/pulseview/default.nix b/pkgs/applications/science/electronics/pulseview/default.nix
> @@ -1,45 +1,33 @@
> [...]
> -  version = "0.4.2";
> +  version = "unstable-2023-10-21";
>  
> -  src = fetchurl {
> -    url = "https://sigrok.org/download/source/pulseview/pulseview-${version}.tar.gz";
> -    hash = "sha256-8EL3ej4bNb8wZmMw427Dj6uNJIw2k8N7fjXUAcO/q8s=";
> +  src = fetchgit {
> +    url = "git://sigrok.org/${pname}";

```suggestion
    url = "git://sigrok.org/pulseview";
```
