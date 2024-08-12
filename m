From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Mon, 12 Aug 2024 23:20:12 +0000
Message-ID: <163583.rc1714466256@nixpkgs.nixlore.dev>
In-Reply-To: <163583.r2234156046@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev> <163583.r2234156046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#discussion_r1714466256
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/haxe/override_haxe_lib_from_hmm.nix b/pkgs/build-support/haxe/override_haxe_lib_from_hmm.nix
> @@ -0,0 +1,103 @@
> [...]
> +          lib.replaceStrings [ "." ] [ "," ] "${override.name}-${override.version}"
> +        }.zip";
> +        hash = hashes."haxelib-${override.name}-${override.version}";
> +      }
> +    else
> +      throw "Unsuported hmm dependancy type \"${override.type}\"";
> +
> +  override_haxe_dependancies =

Spelling
```suggestion
  override_haxe_dependencies =
```
