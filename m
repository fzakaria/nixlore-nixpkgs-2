From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: init at 3.5.1
Date: Mon, 22 Nov 2021 14:27:37 +0000
Message-ID: <146327.rc754328497@nixpkgs.nixlore.dev>
In-Reply-To: <146327.patch.0641e7a0aae5@nixpkgs.nixlore.dev>
References: <146327@nixpkgs.nixlore.dev> <146327.patch.0641e7a0aae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146327#discussion_r754328497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3.5.nix b/pkgs/servers/etcd/3.5.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "etcd-io";
> +    repo = "etcd";
> +    rev = "v${version}";
> +    sha256 = "sha256-Ip7JAWbZBZcc8MXd+Sw05QmTs448fQXpQ5XXo6RW+Gs=";
> +  };
> +
> +  buildPhase = ''
> +    patchShebangs .

It would be nice to only patch required files to speed this up.
