From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-dqlite: init at 1.7.0
Date: Wed, 16 Dec 2020 19:32:22 +0000
Message-ID: <94924.rc544567030@nixpkgs.nixlore.dev>
In-Reply-To: <94924.patch.3d67c746e5d1@nixpkgs.nixlore.dev>
References: <94924@nixpkgs.nixlore.dev> <94924.patch.3d67c746e5d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94924#discussion_r544567030
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/go-dqlite/default.nix b/pkgs/tools/admin/go-dqlite/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "17b0by6vxz7dyrbx7wrrrjn4nd2vlcsdzxwrjkgjzqihgbcx5f75";
> +  };
> +
> +  buildInputs = [
> +    dqlite.dev
> +    libco-canonical.dev
> +    raft-canonical.dev

Why use `.dev`?
