From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ax25-apps: init at 0.0.8-rc5
Date: Thu, 29 Dec 2022 16:54:27 +0000
Message-ID: <208255.rc1059057673@nixpkgs.nixlore.dev>
In-Reply-To: <208255.patch.d050d9d91d83@nixpkgs.nixlore.dev>
References: <208255@nixpkgs.nixlore.dev> <208255.patch.d050d9d91d83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208255#discussion_r1059057673
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/ax25-apps/default.nix b/pkgs/applications/radio/ax25-apps/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "ax25-apps";
> +  version = "0.0.8-rc5";
> +
> +  buildInputs = [ libax25 ncurses ];
> +
> +  # Due to recent unsolvable administrative domain problems with linux-ax25.org,

Keeping this here as explained in previous PRs: https://github.com/NixOS/nixpkgs/pull/207585#discussion_r1056980443
