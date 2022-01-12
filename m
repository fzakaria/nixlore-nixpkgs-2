From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildDotnetModule: wrap executables in preFixup
Date: Wed, 12 Jan 2022 00:07:20 +0000
Message-ID: <154677.rc782615804@nixpkgs.nixlore.dev>
In-Reply-To: <154677.patch.00ea8f615ed1@nixpkgs.nixlore.dev>
References: <154677@nixpkgs.nixlore.dev> <154677.patch.00ea8f615ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154677#discussion_r782615804
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/nbxplorer/default.nix b/pkgs/applications/blockchains/nbxplorer/default.nix
> @@ -17,7 +17,7 @@ buildDotnetModule rec {
>    dotnet-sdk = dotnetCorePackages.sdk_3_1;
>    dotnet-runtime = dotnetCorePackages.aspnetcore_3_1;
>  
> -  postInstall = ''
> +  preFixup = ''

Just to make sure, is the usage of `preFixup` instead of `postFixup` here proposital :thinking: ?
