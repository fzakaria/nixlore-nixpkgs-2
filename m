From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovito: init at 3.4.0
Date: Sun, 31 Jan 2021 23:18:21 +0000
Message-ID: <111396.rc567500879@nixpkgs.nixlore.dev>
In-Reply-To: <111396.patch.6873dc234128@nixpkgs.nixlore.dev>
References: <111396@nixpkgs.nixlore.dev> <111396.patch.6873dc234128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111396#discussion_r567500879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ovito/default.nix b/pkgs/applications/graphics/ovito/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "stuko";
> +    repo = "ovito";
> +    rev = "v${version}";
> +    sha256 = "1y3wr6yzpsl0qm7cicp2mppfszxd0fgx8hm99in9wff9qd0r16b5";
> +  };
> +
> +  buildInputs = [
> +    cmake

Sorry that I missed it but cmake belongs into nativeBuildInputs.
