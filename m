From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swc: init at 0.91.19
Date: Sat, 31 Dec 2022 17:58:14 +0000
Message-ID: <205420.rc1059667622@nixpkgs.nixlore.dev>
In-Reply-To: <205420.patch.b397c8b21616@nixpkgs.nixlore.dev>
References: <205420@nixpkgs.nixlore.dev> <205420.patch.b397c8b21616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205420#discussion_r1059667622
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/swc/default.nix b/pkgs/development/tools/swc/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +rustPlatform.buildRustPackage {
> +  name = "swc";
> +  src = fetchCrate {
> +    version = "0.91.11";
> +    pname = "swc_cli";
> +    sha256 = "sha256-vTmkuiMmvydLzMy+Qa0WST1mKSm2lFbG940VfKEeRI4=";
> +  };

```suggestion

  src = fetchCrate {
    pname = "swc_cli";
    version = "0.91.11";
    hash = "sha256-vTmkuiMmvydLzMy+Qa0WST1mKSm2lFbG940VfKEeRI4=";
  };
```
