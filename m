From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ETH2 Validator node support
Date: Sat, 02 Jan 2021 17:57:57 +0000
Message-ID: <106063.rc550905111@nixpkgs.nixlore.dev>
In-Reply-To: <106063.patch.9fda45589735@nixpkgs.nixlore.dev>
References: <106063@nixpkgs.nixlore.dev> <106063.patch.9fda45589735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106063#discussion_r550905111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  # Work around the "unpacker appears to have produced no directories"
> +  # case that happens when the archive doesn't have a subdirectory.
> +  setSourceRoot = "sourceRoot=`pwd`";
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +  buildInputs = [ stdenv.cc.cc.lib zlib ];
> +  #buildPhase = "";

```suggestion
```
