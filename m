From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phylactery: init at 0.1.1
Date: Wed, 29 Jun 2022 14:05:37 +0000
Message-ID: <179425.rc909679982@nixpkgs.nixlore.dev>
In-Reply-To: <179425.patch.ce910fca8841@nixpkgs.nixlore.dev>
References: <179425@nixpkgs.nixlore.dev> <179425.patch.ce910fca8841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179425#discussion_r909679982
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/phylactery/default.nix b/pkgs/servers/web-apps/phylactery/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromSourcehut {
> +    owner = "~cnx";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-HcpdPQ1WOMFNdfsZb//GvUVBCbmS3jARbcXjchlv2oE=";
> +  };
> +
> +  goDeps = null;

That's [the default](https://github.com/nixos/nixpkgs/blob/74499b178ebfbec52639f4aae4b5543df7bf27b2/pkgs/development/go-packages/generic/default.nix#L33). Maybe it is good to keep it to emphasize the lack of dependencies though.
