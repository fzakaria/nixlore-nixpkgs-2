From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cert-manager-ctl: init 1.7.1
Date: Fri, 04 Feb 2022 22:07:57 +0000
Message-ID: <156599.rc799846069@nixpkgs.nixlore.dev>
In-Reply-To: <156599.rc798960049@nixpkgs.nixlore.dev>
References: <156599@nixpkgs.nixlore.dev> <156599.rc798960049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156599#discussion_r799846069
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cmctl/default.nix b/pkgs/applications/networking/cluster/cmctl/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "sha256-3akDm3mAp10ilAz6oAMblXzBpU0BGMxzOTqHYJvg9AY=";
> +  };
> +
> +  vendorSha256 = "sha256-4zhdpedOmLl/i1G0QCto4ACxguWRZLzOm5HfMBMtvPY=";
> +
> +  subPackages = [ "cmd/ctl" ];
> +
> +  ldflags = [ "-s" "-w" ];

When I first packaged the package the monkey patch was necessary. But someone made a patch for the flag since then. It is okay now.

The flag default value was reversed, it's use is not required anymore.
