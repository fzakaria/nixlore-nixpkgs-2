From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] humility: init at unstable-2022-09-15
Date: Sun, 25 Sep 2022 03:49:24 +0000
Message-ID: <192842.rc979349574@nixpkgs.nixlore.dev>
In-Reply-To: <192842.patch.63d54a85c19b@nixpkgs.nixlore.dev>
References: <192842@nixpkgs.nixlore.dev> <192842.patch.63d54a85c19b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192842#discussion_r979349574
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/humility/default.nix b/pkgs/development/tools/rust/humility/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, libftdi
> +, cargo-readme
> +, pkg-config
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "humility";
> +  version = "unstable-09-15-2022";

The date should be in `YYYY-MM-DD` format.

```suggestion
  version = "unstable-2022-09-15";
```
