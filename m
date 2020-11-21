From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packet-sd: init at 0.0.3
Date: Sat, 21 Nov 2020 19:27:48 +0000
Message-ID: <104500.rc528233375@nixpkgs.nixlore.dev>
In-Reply-To: <104500.rc528206864@nixpkgs.nixlore.dev>
References: <104500@nixpkgs.nixlore.dev> <104500.rc528206864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104500#discussion_r528233375
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/packet-sd/default.nix b/pkgs/development/tools/packet-sd/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "packethost";
> +    repo = "prometheus-packet-sd";
> +    rev = "v0.0.3";
> +    sha256 = "sha256-2k8AsmyhQNNZCzpVt6JdgvI8IFb5pRi4ic6Yn2NqHMM=";
> +  };
> +
> +  vendorSha256 = null;

There are no dependencies that have to be fetched. The build actually failed and told me to set this to null.
