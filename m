From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workbench: init at 43.3
Date: Tue, 03 Jan 2023 14:43:47 +0000
Message-ID: <208866.rc1060652311@nixpkgs.nixlore.dev>
In-Reply-To: <208866.patch.17de7db78367@nixpkgs.nixlore.dev>
References: <208866@nixpkgs.nixlore.dev> <208866.patch.17de7db78367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208866#discussion_r1060652311
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/workbench/default.nix b/pkgs/development/tools/workbench/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    owner = "sonnyp";
> +    repo = "Workbench";
> +    rev = "v${version}";
> +    sha256 = "sha256-4vCVJtdnVSqZOLViSU+pLM1Ag0vu7DAkrVvZBXOI4Yc=";
> +  };
> +
> +  postPatch = ''
> +    # Fix blueprint-compiler binary path

This should be upstreamed.
