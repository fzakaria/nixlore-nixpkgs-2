From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] witness: init at 0.1.1
Date: Mon, 07 Feb 2022 14:56:31 +0000
Message-ID: <158438.rc800739200@nixpkgs.nixlore.dev>
In-Reply-To: <158438.patch.6df6f276a36d@nixpkgs.nixlore.dev>
References: <158438@nixpkgs.nixlore.dev> <158438.patch.6df6f276a36d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158438#discussion_r800739200
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/witness/default.nix b/pkgs/tools/security/witness/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  vendorSha256 = "sha256-zkLparWJsuqrhOQxxV37dBqt6fwpSinTO+paJkbl+sM=";
> +
> +  # We only want the witness binary, not the helper utilities for generating docs.
> +  subPackages = [ "cmd/witness" ];
> +
> +  meta = with lib; {
> +    description = "A pluggable framework for software supply chain security. Witness prevents tampering of build materials and verifies the integrity of the build process from source to target";
> +    homepage = "github.com/testifysec/witness";

```suggestion
    homepage = "https://github.com/testifysec/witness";
```
