From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edge-runtime: init at 1.6.7
Date: Wed, 12 Jul 2023 18:34:04 +0000
Message-ID: <242442.rc1261585119@nixpkgs.nixlore.dev>
In-Reply-To: <242442.patch.6f7817837894@nixpkgs.nixlore.dev>
References: <242442@nixpkgs.nixlore.dev> <242442.patch.6f7817837894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242442#discussion_r1261585119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/edge-runtime/default.nix b/pkgs/development/web/edge-runtime/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +}:
> +
> +let
> +  pname = "edge-runtime";
> +  version = "1.6.6";
> +in
> +rustPlatform.buildRustPackage {
> +  inherit pname version;

```suggestion
rustPlatform.buildRustPackage rec {
  pname = "edge-runtime";
  version = "1.6.6";
```
