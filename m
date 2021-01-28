From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-limit: init at 0.0.4
Date: Thu, 28 Jan 2021 00:20:50 +0000
Message-ID: <110970.rc565732694@nixpkgs.nixlore.dev>
In-Reply-To: <110970.patch.06f62809cb49@nixpkgs.nixlore.dev>
References: <110970@nixpkgs.nixlore.dev> <110970.patch.06f62809cb49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110970#discussion_r565732694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-limit/default.nix b/pkgs/development/tools/rust/cargo-limit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "cargo-limit";
> +  version = "0.0.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "alopatindev";
> +    repo = "cargo-limit";
> +    rev = "b448df80b5b2cbd6aad33fd0dcdc0e4edef52610";

```suggestion
    rev = version;
```
