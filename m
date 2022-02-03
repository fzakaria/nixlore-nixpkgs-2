From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cert-manager-ctl: init 1.7.1
Date: Thu, 03 Feb 2022 11:00:49 +0000
Message-ID: <156599.rc798448308@nixpkgs.nixlore.dev>
In-Reply-To: <156599.rc797203413@nixpkgs.nixlore.dev>
References: <156599@nixpkgs.nixlore.dev> <156599.rc797203413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156599#discussion_r798448308
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cert-manager-ctl/default.nix b/pkgs/applications/networking/cluster/cert-manager-ctl/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-xLjYfnvrfAhtXsQT6+IabAcI+cZozABB3refAbX8jrE=";
> +  runVend = true;
> +
> +  postPatch = ''
> +    substituteInPlace cmd/ctl/pkg/build/commands/commands.go \
> +      --replace 'var registerCompletion = "false"' 'var registerCompletion = "true"'

Thanks. Done.
