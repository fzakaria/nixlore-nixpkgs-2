From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] booster: init at 0.9
Date: Sun, 27 Nov 2022 10:28:01 +0000
Message-ID: <203017.rc1032905273@nixpkgs.nixlore.dev>
In-Reply-To: <203017.patch.468460793593@nixpkgs.nixlore.dev>
References: <203017@nixpkgs.nixlore.dev> <203017.patch.468460793593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203017#discussion_r1032905273
X-GitHub-Login: gador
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

[Upstream provides tests](https://github.com/anatol/booster/tree/master/tests) so why don't we use them here?
