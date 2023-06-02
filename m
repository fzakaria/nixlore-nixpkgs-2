From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: init at 0.9.2
Date: Fri, 02 Jun 2023 21:02:27 +0000
Message-ID: <234977.rc1214837521@nixpkgs.nixlore.dev>
In-Reply-To: <234977.rc1214743505@nixpkgs.nixlore.dev>
References: <234977@nixpkgs.nixlore.dev> <234977.rc1214743505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234977#discussion_r1214837521
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/livebook/default.nix b/pkgs/servers/web-apps/livebook/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  src = fetchFromGitHub {
> +    owner = "livebook-dev";
> +    repo = "livebook";
> +    rev = "v${version}";
> +    sha256 = "khC3gtRvywgAY6qHslZgAV3kmziJgKhdCB8CDg/HkIU=";

Done!
