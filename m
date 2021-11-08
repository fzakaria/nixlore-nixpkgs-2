From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvscode-server: init at 1.62.0
Date: Mon, 08 Nov 2021 09:21:02 +0000
Message-ID: <145012.rc744534881@nixpkgs.nixlore.dev>
In-Reply-To: <145012.patch.7ff8f9ab3660@nixpkgs.nixlore.dev>
References: <145012@nixpkgs.nixlore.dev> <145012.patch.7ff8f9ab3660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145012#discussion_r744534881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
> @@ -0,0 +1,183 @@
> [...]
> +    x86_64-linux = "linux-x64";
> +    aarch64-linux = "linux-arm64";
> +    x86_64-darwin = "darwin-x64";
> +  }.${system} or (throw "Unsupported system ${system}");
> +
> +in stdenv.mkDerivation rec {
> +  pname = "openvscode-server";
> +  commit = "30f49560a5c269fba8177c28c5e5feedc13a98fe";

```suggestion
```
unused
