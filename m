From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.shell: uses default model
Date: Sun, 07 Feb 2021 16:01:23 +0000
Message-ID: <112284.rc571638942@nixpkgs.nixlore.dev>
In-Reply-To: <112284.patch.a9e03c40a1da@nixpkgs.nixlore.dev>
References: <112284@nixpkgs.nixlore.dev> <112284.patch.a9e03c40a1da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112284#discussion_r571638942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/shell/default.nix b/pkgs/applications/networking/cluster/terraform-providers/shell/default.nix
> @@ -1,32 +0,0 @@
> [...]
> -
> -  doCheck = false;
> -
> -  subPackages = [ "." ];
> -
> -  # Terraform allows checking the provider versions, but this breaks
> -  # if the versions are not provided via file paths.
> -  postInstall = "mv $out/bin/${pname}{,_v${version}}";

Is this lost?
