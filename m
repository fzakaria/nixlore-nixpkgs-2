From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciscoPacketTracer8: 8.2.0 -> 8.2.1, refactor
Date: Thu, 11 May 2023 02:39:57 +0000
Message-ID: <231195.rc1190579035@nixpkgs.nixlore.dev>
In-Reply-To: <231195.patch.575d8becd428@nixpkgs.nixlore.dev>
References: <231195@nixpkgs.nixlore.dev> <231195.patch.575d8becd428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231195#discussion_r1190579035
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cisco-packet-tracer/8.nix b/pkgs/applications/networking/cisco-packet-tracer/8.nix
> @@ -21,106 +22,96 @@
> [...]
> -        --prefix LD_LIBRARY_PATH : "$out/opt/pt/bin"
> -
> -      # Keep source archive cached, to avoid re-downloading
> -      ln -s $src $out/usr/share/
> -    '';
> +  hashes = {
> +    "8.2.0" = "1b19885d59f6130ee55414fb02e211a1773460689db38bfd1ac7f0d45117ed16";
> +    "8.2.1" = "1fh79r4fnh9gjxjh39gcp4j7npgs5hh3qhrhx74x8x546an3i0s2";

Any specific reason why have both hashes?
