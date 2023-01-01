From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] urbit: 0.7.3 -> 1.15
Date: Sun, 01 Jan 2023 01:20:32 +0000
Message-ID: <208483.rc1059694288@nixpkgs.nixlore.dev>
In-Reply-To: <208483.patch.a397b9e8e0b5@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev> <208483.patch.a397b9e8e0b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483#discussion_r1059694288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/urbit/ca-bundle.nix b/pkgs/misc/urbit/ca-bundle.nix
> @@ -0,0 +1,29 @@
> [...]
> +    xxd -i include/ca-bundle.crt > ca-bundle.h
> +
> +    mkdir -p $out/include
> +
> +    mv ca-bundle.h $out/include
> +  '';
> +
> +  preferLocalBuild = true;

use runCommand instead
