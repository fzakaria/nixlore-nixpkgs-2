From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: cleanup; point dotnet-sdk alias to 5.0; remove unsupported SDKs
Date: Mon, 18 Oct 2021 21:04:35 +0000
Message-ID: <139571.rc731315413@nixpkgs.nixlore.dev>
In-Reply-To: <139571.patch.eca667180beb@nixpkgs.nixlore.dev>
References: <139571@nixpkgs.nixlore.dev> <139571.patch.eca667180beb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139571#discussion_r731315413
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyfin/default.nix b/pkgs/servers/jellyfin/default.nix
> @@ -34,10 +35,6 @@ let
>        "musl-");
>    # https://docs.microsoft.com/en-us/dotnet/core/rid-catalog#using-rids
>    runtimeId = "${os}-${musl}${arch}";
> -
> -  dotnet-sdk = dotnetCorePackages.sdk_5_0;

Same as above.
