From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] func: init at 1.7.0
Date: Fri, 28 Oct 2022 10:27:17 +0000
Message-ID: <197996.rc1007911713@nixpkgs.nixlore.dev>
In-Reply-To: <197996.rc1007796242@nixpkgs.nixlore.dev>
References: <197996@nixpkgs.nixlore.dev> <197996.rc1007796242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197996#discussion_r1007911713
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/func/default.nix b/pkgs/applications/networking/cluster/func/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  vendorSha256 = null;
> +
> +  subPackages = [ "cmd/func" ];
> +
> +  ldflags = [
> +    "-X main.vers=v${version}"

Added date as epoch with same format as from the makefile, set hash to version like kyverno's derivation.
