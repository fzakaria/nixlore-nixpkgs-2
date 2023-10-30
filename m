From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisparr: init at 2.0.0.548 + nixos/whisparr: initial commit
Date: Mon, 30 Oct 2023 09:45:10 +0000
Message-ID: <244172.rc1375932479@nixpkgs.nixlore.dev>
In-Reply-To: <244172@nixpkgs.nixlore.dev>
References: <244172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244172#discussion_r1375932479
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/whisparr/default.nix b/pkgs/servers/whisparr/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    arm64-linux-hash = "sha256-4j9dBsBZMZgwLjxBWdOtljM3e8/RzeyFVIeZqrIzzLc=";
> +    x64-linux-hash = "sha256-jEwUteN4cug6bRs1CQDD9FeYTcLHaxxcus2I6Q6OWIw=";
> +    x64-osx-hash = "sha256-6tEEVMOPDAIoboK08h8TkZGUGo/qeBiRZYyKKS5nkjI=";
> +  }."${arch}-${os}-hash";
> +in
> +stdenv.mkDerivation rec {
> +  pname = "whisparr";
> +  version = "2.0.0.269";

287 has been released by now.
