From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zk: init at 0.7.0
Date: Tue, 26 Oct 2021 14:24:32 +0000
Message-ID: <143020.rc736600787@nixpkgs.nixlore.dev>
In-Reply-To: <143020.patch.40a464926172@nixpkgs.nixlore.dev>
References: <143020@nixpkgs.nixlore.dev> <143020.patch.40a464926172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143020#discussion_r736600787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zk/default.nix b/pkgs/applications/office/zk/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "sha256-C3/V4v8lH4F3S51egEw5d51AI0n5xzBQjwhrI64FEGA=";
> +  };
> +
> +  buildInputs = [ icu ];
> +
> +  CGO_ENABLED = 1;
> +
> +  preBuild = ''buildFlagsArray+=("-tags" "fts5 icu")'';

Please use tags directly.
