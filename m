From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] txtpbfmt: init at unstable-2022-06-08
Date: Tue, 05 Jul 2022 07:59:26 +0000
Message-ID: <180187.rc913500935@nixpkgs.nixlore.dev>
In-Reply-To: <180187.patch.2abf031a476e@nixpkgs.nixlore.dev>
References: <180187@nixpkgs.nixlore.dev> <180187.patch.2abf031a476e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180187#discussion_r913500935
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/txtpbfmt/default.nix b/pkgs/development/tools/txtpbfmt/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  rev = "fc78c767cd6a4e6e3953f5d72f1e0e4c5811990b";
> +
> +  src = fetchFromGitHub {
> +    owner = "protocolbuffers";
> +    repo = "txtpbfmt";
> +    inherit rev;
> +    sha256 = "sha256-5Pj2REFrzWCzrqdplNlyfX+sJqPjXEld6MFNy0S3MFM=";
> +  };

`rev` can be put inside `fetchFromGitHub` instead of `mkDerivation` as the build process doesn't requires it.
