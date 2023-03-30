From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wgautomesh: init at 0.1.0
Date: Thu, 30 Mar 2023 06:44:20 +0000
Message-ID: <223749.rc1152801781@nixpkgs.nixlore.dev>
In-Reply-To: <223749.patch.a14d424d8512@nixpkgs.nixlore.dev>
References: <223749@nixpkgs.nixlore.dev> <223749.patch.a14d424d8512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223749#discussion_r1152801781
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wgautomesh/default.nix b/pkgs/tools/networking/wgautomesh/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-DGDVjQ4fr4/F1RE0qVc5CWcXrrCEswCF7rQQwlKzMPA=";
> +
> +  meta = with lib; {
> +    description = "A simple utility to help configure a full-mesh wireguard network";
> +    homepage = "https://git.deuxfleurs.fr/Deuxfleurs/wgautomesh";
> +    license = licenses.agpl3;

`agpl3Only` or `agpl3Plus` is preferred.
