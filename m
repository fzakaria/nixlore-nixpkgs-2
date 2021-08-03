From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprotobuf-mutator: init at 1.0
Date: Tue, 03 Aug 2021 21:54:03 +0000
Message-ID: <132488.rc682127830@nixpkgs.nixlore.dev>
In-Reply-To: <132488.rc682097861@nixpkgs.nixlore.dev>
References: <132488@nixpkgs.nixlore.dev> <132488.rc682097861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132488#discussion_r682127830
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprotobuf-mutator/default.nix b/pkgs/development/libraries/libprotobuf-mutator/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    sha256 = "sha256-E4EL0c/v1IAZ7nDQQFRflls5BG5juUfq0ztTBuAGDXk=";
> +  };
> +
> +  patches = [ ./local_googletest.patch ];
> +
> +  postPatch = ''
> +    # Remove examples as they require to pull external repositories.
> +    rm -R examples/

These two are aliases to the same thing.
Why is that a suggested change? This feels beyond nitpicking...
