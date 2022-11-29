From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Tue, 29 Nov 2022 18:43:26 +0000
Message-ID: <202526.rc1035141210@nixpkgs.nixlore.dev>
In-Reply-To: <202526.patch.8e137824d636@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev> <202526.patch.8e137824d636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#discussion_r1035141210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
> @@ -37,17 +42,34 @@ rec {
> [...]
> +    skylake-avx512 = "x86_64-v4";
> +    cannonlake     = "x86_64-v4";
> +    icelake-client = "x86_64-v4";
> +    icelake-server = "x86_64-v4";
> +    cascadelake    = "x86_64-v4";
> +    cooperlake     = "x86_64-v4";
> +    tigerlake      = "x86_64-v4";
> +  };

I am not sure if we need those now at all after I added the microarchitecture levels to inferiors
