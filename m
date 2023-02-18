From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paging-calculator: init at 0.1.2
Date: Sat, 18 Feb 2023 02:51:52 +0000
Message-ID: <216865.rc1110529673@nixpkgs.nixlore.dev>
In-Reply-To: <216865.patch.4d6552b48e75@nixpkgs.nixlore.dev>
References: <216865@nixpkgs.nixlore.dev> <216865.patch.4d6552b48e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216865#discussion_r1110529673
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/paging-calculator/default.nix b/pkgs/development/tools/paging-calculator/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "paging-calculator";
> +  version = "0.1.2";
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "sha256-9DbpfJbarWXYGNzTqfHHSaKFqSJ59E/VhOhuMUWk8ho=";

```suggestion
    hash = "sha256-9DbpfJbarWXYGNzTqfHHSaKFqSJ59E/VhOhuMUWk8ho=";
```
