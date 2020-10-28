From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piglit: init at unstable-2020-10-28
Date: Wed, 28 Oct 2020 15:46:08 +0000
Message-ID: <101941.rc513552909@nixpkgs.nixlore.dev>
In-Reply-To: <101941.patch.2907f280d3d9@nixpkgs.nixlore.dev>
References: <101941@nixpkgs.nixlore.dev> <101941.patch.2907f280d3d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101941#discussion_r513552909
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/piglit/default.nix b/pkgs/tools/graphics/piglit/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +, libXrender
> +, libxcb
> +, libxkbcommon
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "piglit";
> +  version = "unstable-2020-10-28";

Latest commit is 23 Oct, 2020:
```suggestion
  version = "unstable-2020-10-23";
```
