From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] booster: init at 0.9
Date: Sun, 27 Nov 2022 12:03:04 +0000
Message-ID: <203017.rc1032918678@nixpkgs.nixlore.dev>
In-Reply-To: <203017.rc1032905273@nixpkgs.nixlore.dev>
References: <203017@nixpkgs.nixlore.dev> <203017.rc1032905273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203017#discussion_r1032918678
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/booster/default.nix b/pkgs/applications/system/booster/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-kalVFVBb+ngoUpm+iiIHGS6vBVLEvTVyKuSMSMbp7Qc=";
> +  };
> +
> +  vendorHash = "sha256-GD+nsT4/Y2mTF+ztOC3N560BY5+QSfsPrXZ+dJYtzAw=";
> +
> +  doCheck = false;

the check phase is disabled because integration tests need kernel and other impure resources to function
