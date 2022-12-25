From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Sun, 25 Dec 2022 18:57:36 +0000
Message-ID: <207108.rc1056987776@nixpkgs.nixlore.dev>
In-Reply-To: <207108.patch.b78d0ea9084f@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev> <207108.patch.b78d0ea9084f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#discussion_r1056987776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nix-monitored/default.nix b/pkgs/tools/nix/nix-monitored/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  inherit (nix)
> +    outputs
> +    version
> +    ;
> +  pname = "nix-monitored";

lets make this pretty

```suggestion
  pname = "nix-monitored";
  inherit (nix) version outputs;
```
