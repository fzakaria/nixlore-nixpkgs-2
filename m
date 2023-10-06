From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pid1: init at 0.1.2
Date: Fri, 06 Oct 2023 04:52:20 +0000
Message-ID: <258928.rc1348240983@nixpkgs.nixlore.dev>
In-Reply-To: <258928.rc1345777051@nixpkgs.nixlore.dev>
References: <258928@nixpkgs.nixlore.dev> <258928.rc1345777051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258928#discussion_r1348240983
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/pid1/default.nix b/pkgs/applications/virtualization/pid1/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "pid1-rs";
> +    # Contains fixes for Cargo.lock. Should be updated to 0.1.2 when
> +    # that gets released.
> +    rev = "be6f061";
> +    sha256 = "sha256-n0EOGgy5ALB/LJAkBMzBcx7gyQtwtDJsSDEhquPXPaM=";
> +  };
> +
> +  cargoSha256 = "sha256-62UlQUQeeCVMxY2o2LrOo0xIpoPZyuSnL8AGDwMge84=";

Fixed, thanks!
