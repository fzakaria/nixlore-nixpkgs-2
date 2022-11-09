From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: 5.3.0 -> 5.3.1 & aggregate
Date: Wed, 09 Nov 2022 17:24:54 +0000
Message-ID: <198770.rc1018222288@nixpkgs.nixlore.dev>
In-Reply-To: <198770.rc1017729113@nixpkgs.nixlore.dev>
References: <198770@nixpkgs.nixlore.dev> <198770.rc1017729113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198770#discussion_r1018222288
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocsparse/default.nix b/pkgs/development/libraries/rocsparse/default.nix
> @@ -0,0 +1,148 @@
> [...]
> +  pname = "rocsparse";
> +  rocmVersion = "5.3.1";
> +  version = "2.3.2-${rocmVersion}";
> +
> +  outputs = [
> +    "out"
> +  ] ++ lib.optionals (buildTests || buildBenchmarks) [
> +    "test"

Probably yes, see: https://github.com/Madouura/nixos-config/blob/0e4236c18a468abd300b3df5c2657dba6f763ec0/hosts/machines/ura/modules/system/hardware.nix#L6-L9
