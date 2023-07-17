From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-server: init at 1.1.8
Date: Mon, 17 Jul 2023 12:50:49 +0000
Message-ID: <243556.rc1265309761@nixpkgs.nixlore.dev>
In-Reply-To: <243556.patch.1e0904de3443@nixpkgs.nixlore.dev>
References: <243556@nixpkgs.nixlore.dev> <243556.patch.1e0904de3443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243556#discussion_r1265309761
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rustdesk-server/default.nix b/pkgs/servers/rustdesk-server/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rustdesk";
> +    repo = "rustdesk-server";
> +    rev = version;
> +    hash = "sha256-KzIylbPe+YN513UNFuisvDAIe4kICGYDUrfURDOw/no=";
> +  };
> +
> +  cargoLock = {

Why not specify the cargo hash rather than vendoring the file and adding the hashes for the git deps?
