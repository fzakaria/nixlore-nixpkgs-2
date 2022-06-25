From: "shikanime" <shikanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crc: init at 2.4.1 with aarch64-darwin support
Date: Sat, 25 Jun 2022 20:10:18 +0000
Message-ID: <179048.rc906719731@nixpkgs.nixlore.dev>
In-Reply-To: <179048.patch.44df96545e4a@nixpkgs.nixlore.dev>
References: <179048@nixpkgs.nixlore.dev> <179048.patch.44df96545e4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179048#discussion_r906719731
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname = "crc";
> +  version = "2.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "code-ready";
> +    repo = "crc";
> +    rev = "v${version}";
> +    sha256 = "sha256-4ckHvIswVwECAKsa/yN9rJSqZb04ZP1Zomq+1UdT1OY=";

Nothing critical but you can drop the `sha256-` prefix 🙂
