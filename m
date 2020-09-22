From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vivado: init at 2017.2
Date: Tue, 22 Sep 2020 01:26:05 +0000
Message-ID: <93436.rc492431146@nixpkgs.nixlore.dev>
In-Reply-To: <93436.rc492117962@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev> <93436.rc492117962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436#discussion_r492431146
X-GitHub-Login: matthuszagh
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

@9999years definitely. The only thing is I can't guarantee the builder will work for anything other than this version. For instance, the builder failed for 2019.
