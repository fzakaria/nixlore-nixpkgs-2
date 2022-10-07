From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apache-directory-server: init at 2.0.0.AM26
Date: Fri, 07 Oct 2022 11:39:52 +0000
Message-ID: <192649.rc989992590@nixpkgs.nixlore.dev>
In-Reply-To: <192649@nixpkgs.nixlore.dev>
References: <192649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192649#discussion_r989992590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/janusgraph/default.nix b/pkgs/servers/janusgraph/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "0.6.2";
> +
> +  src = fetchzip {
> +    url = "https://github.com/JanusGraph/janusgraph/releases/download/v${version}/janusgraph-${version}.zip";
> +    sha256 = "sha256-8TMYk8gGyL71zcFk0Lgo7Isvm4k3eh/H6PjfVePpkI4=";
> +  };
> +
> +  buildInputs = [ makeWrapper ];

And here
