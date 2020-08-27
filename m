From: "kcalvinalvin" <kcalvinalvin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add btcpayserver
Date: Thu, 27 Aug 2020 05:52:28 +0000
Message-ID: <95104.rc478153337@nixpkgs.nixlore.dev>
In-Reply-To: <95104.rc475106557@nixpkgs.nixlore.dev>
References: <95104@nixpkgs.nixlore.dev> <95104.rc475106557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95104#discussion_r478153337
X-GitHub-Login: kcalvinalvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/btcpayserver/default.nix b/pkgs/applications/blockchains/btcpayserver/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  };
> +  buildInputs = [dotnet-sdk dotnetPackages.Nuget];
> +
> +  buildPhase = ''
> +    mkdir home
> +    export HOME=$PWD/home
> +
> +    export DOTNET_CLI_TELEMETRY_OPTOUT=1

I've added ```DOTNET_CLI_TELEMETRY_OPTOUT=1```
