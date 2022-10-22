From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauray: init at 1.0.1
Date: Sat, 22 Oct 2022 04:05:54 +0000
Message-ID: <196855.rc1002325490@nixpkgs.nixlore.dev>
In-Reply-To: <196855.patch.2e9c023d0b56@nixpkgs.nixlore.dev>
References: <196855@nixpkgs.nixlore.dev> <196855.patch.2e9c023d0b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196855#discussion_r1002325490
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tauray/default.nix b/pkgs/applications/graphics/tauray/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = pname;
> +  version = version;
> +
> +  src = fetchFromGitHub {
> +    owner = "vga-group";
> +    repo = "tauray";
> +    rev = "v${version}";

```suggestion
    rev = "v${finalAttrs.version}";
```
