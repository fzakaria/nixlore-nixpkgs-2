From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: sort output not the input
Date: Wed, 09 Mar 2022 16:01:08 +0000
Message-ID: <162187.rc822814687@nixpkgs.nixlore.dev>
In-Reply-To: <162187.rc822812531@nixpkgs.nixlore.dev>
References: <162187@nixpkgs.nixlore.dev> <162187.rc822812531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162187#discussion_r822814687
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -8,6 +8,7 @@ if [ $# -eq 0 ]; then
>  fi
>  
>  pkgs=$1
> +tmpfile=$(mktemp /tmp/nuget-to-nix.XXXXXX)

Was just about to suggest this :)
