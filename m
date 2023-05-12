From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] present-cli: init at 0.2.2
Date: Fri, 12 May 2023 05:36:37 +0000
Message-ID: <231398.rc1191924896@nixpkgs.nixlore.dev>
In-Reply-To: <231398.patch.7eac722675d6@nixpkgs.nixlore.dev>
References: <231398@nixpkgs.nixlore.dev> <231398.patch.7eac722675d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231398#discussion_r1191924896
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/present-cli/default.nix b/pkgs/tools/misc/present-cli/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "+kCHe84ikdCLd7j5YwP2j3xz+XTzzo/kLy+b9YUFDnI=";
> +  };
> +
> +  cargoSha256 = "VKY/FQUrFWtLxKoK6LP6qPMqNN4absZvnAbH9mha1fI=";
> +
> +  # required for tests
> +  preBuild = ''
> +    patchShebangs bin/get_version

This is normally done in the `postPatch` phase.
