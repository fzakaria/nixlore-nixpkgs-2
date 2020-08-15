From: "kcalvinalvin" <kcalvinalvin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add btcpayserver
Date: Sat, 15 Aug 2020 06:47:02 +0000
Message-ID: <95104.rc470946406@nixpkgs.nixlore.dev>
In-Reply-To: <95104.rc469787118@nixpkgs.nixlore.dev>
References: <95104@nixpkgs.nixlore.dev> <95104.rc469787118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95104#discussion_r470946406
X-GitHub-Login: kcalvinalvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/btcpayserver/create-deps.sh b/pkgs/applications/blockchains/btcpayserver/create-deps.sh
> @@ -0,0 +1,32 @@
> +# 0. May need to run `dotnet nuget locals all --clear` if the user has built
> +# the package with dotnet previously
> +# 1. create a log with `dotnet restore -v n MyPackage.sln > mypackage-restore.log
> +# 2. then call ./create-deps.sh mypackage-restore.log

There are a lot of dotnet packages using a variation of this script. I took it and adjusted it slightly from one of them. Not sure where it originated though.
