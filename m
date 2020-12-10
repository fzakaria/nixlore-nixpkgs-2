From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.6.0-git
Date: Thu, 10 Dec 2020 20:42:01 +0000
Message-ID: <106576.rc540482460@nixpkgs.nixlore.dev>
In-Reply-To: <106576.patch.624acc829daf@nixpkgs.nixlore.dev>
References: <106576@nixpkgs.nixlore.dev> <106576.patch.624acc829daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106576#discussion_r540482460
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/imhex/default.nix b/pkgs/applications/editors/imhex/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  hardeningDisable = [ "format" ];
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  buildInputs = [ nlohmann_json capstone file glfw3 glm jsoncpp llvm_9 openssl python38 ];
> +
> +  patches = [ ./default-db.patch ];

please submit the patch upstream, and fetch the corresponding commit (in your fork) with fetchpatch.
