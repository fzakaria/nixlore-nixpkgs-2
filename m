From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vivado: init at 2017.2
Date: Fri, 02 Dec 2022 01:59:46 +0000
Message-ID: <93436.rc1037720845@nixpkgs.nixlore.dev>
In-Reply-To: <93436.rc492117962@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev> <93436.rc492117962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436#discussion_r1037720845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/vivado/default.nix b/pkgs/applications/science/electronics/vivado/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +      This nix expression requires that ${name} is already part of the store.
> +      Login to Xilinx, download from
> +      https://www.xilinx.com/support/download.html,
> +      rename the file to ${name}, and add it to the nix store with
> +      "nix-prefetch-url file:///path/to/${name}".
> +    '';
> +    sha256 = "06pb4wjz76wlwhhzky9vkyi4aq6775k63c2kw3j9prqdipxqzf9j";
> +  };

> with `vivado.override { name = "..."; sha256 = "..."; }` rather than making an overlay

> For instance, the builder failed for 2019.

Than we should not add this and let people overwrite it with overwriteAttr
