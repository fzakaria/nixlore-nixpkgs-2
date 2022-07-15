From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_10: init at 2.10.0
Date: Fri, 15 Jul 2022 01:26:08 +0000
Message-ID: <181180.rc921731001@nixpkgs.nixlore.dev>
In-Reply-To: <181180.rc921592826@nixpkgs.nixlore.dev>
References: <181180@nixpkgs.nixlore.dev> <181180.rc921592826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181180#discussion_r921731001
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -47,59 +47,31 @@ in lib.makeExtensible (self: {
> [...]
>  
> -  nix_2_4 = common {
> -    version = "2.4";
> -    sha256 = "sha256-op48CCDgLHK0qV1Batz4Ln5FqBiRjlE6qHTiZgt3b6k=";
> -    # https://github.com/NixOS/nix/pull/5537
> -    patches = [ ./patches/install-nlohmann_json-headers.patch ];
> -  };
> +  nix_2_4 = throw "nixVersions.nix_2_4 has been removed";

There would be direct references to `nixVersions.*` out there, leave these throws here makes me feel more comfortable.
