From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlistsvg: init at 1.0.2
Date: Sat, 09 Sep 2023 20:55:22 +0000
Message-ID: <247433.rc1320653104@nixpkgs.nixlore.dev>
In-Reply-To: <247433.rc1320628565@nixpkgs.nixlore.dev>
References: <247433@nixpkgs.nixlore.dev> <247433.rc1320628565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247433#discussion_r1320653104
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/netlistsvg/default.nix b/pkgs/applications/science/logic/netlistsvg/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    netlistsvg circuit.json -o circuit.svg
> +    test -s circuit.svg
> +    touch $out
> +  '';
> +
> +  meta = {
> +    description = "Draw SVG digital circuits schematics from yosys JSON netlists";
> +    homepage = "https://neilturley.dev/netlistsvg/";

Sorry about that. https://github.com/NixOS/nixpkgs/pull/254292
