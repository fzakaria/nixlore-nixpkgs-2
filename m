From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-workstation: 16.2.3 -> 17.0.0 and support macOS guests
Date: Thu, 24 Nov 2022 18:00:57 +0000
Message-ID: <200664.rc1031753558@nixpkgs.nixlore.dev>
In-Reply-To: <200664.rc1031567399@nixpkgs.nixlore.dev>
References: <200664@nixpkgs.nixlore.dev> <200664.rc1031567399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200664#discussion_r1031753558
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -73,15 +79,47 @@ stdenv.mkDerivation rec {
> [...]
>    src = fetchurl {
> -    url = "https://download3.vmware.com/software/WKST-1623-LX-New/VMware-Workstation-Full-${version}-${build}.x86_64.bundle";
> -    sha256 = "sha256-+JE1KnRfawcaBannIyEr1TNZTF7YXRYYaFMVq0/erbM=";
> +    url = "https://download3.vmware.com/software/WKST-1700-LX/VMware-Workstation-Full-${version}-${build}.x86_64.bundle";
> +    sha256 = "sha256-kBTocGb1tg5i+dvWmOaPfPUHxrWcX8/obeKqRGR+mRA=";
> +  };
> +
> +  darwinIsoSrc = fetchurl {

Understood - resolved this now and pushed the change. :)
