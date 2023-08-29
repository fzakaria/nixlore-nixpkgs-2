From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immich: init at 1.79.1
Date: Tue, 29 Aug 2023 16:01:47 +0000
Message-ID: <244803.rc1309053125@nixpkgs.nixlore.dev>
In-Reply-To: <244803.rc1309024553@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev> <244803.rc1309024553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803#discussion_r1309053125
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/immich/default.nix b/pkgs/servers/immich/default.nix
> @@ -0,0 +1,238 @@
> [...]
> +    rev = "v${version}";
> +    inherit (sources) hash;
> +  };
> +
> +  cli = buildNpmPackage' {
> +    pname = "immich-cli";
> +    inherit version;
> +    src = "${src}/cli";

See comment above
