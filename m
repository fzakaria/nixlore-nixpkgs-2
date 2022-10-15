From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.masari: 0.1.4.0 -> latest-2022-10-09
Date: Sat, 15 Oct 2022 02:35:13 +0000
Message-ID: <195293.rc996240739@nixpkgs.nixlore.dev>
In-Reply-To: <195293.patch.a67c95c3417a@nixpkgs.nixlore.dev>
References: <195293@nixpkgs.nixlore.dev> <195293.patch.a67c95c3417a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195293#discussion_r996240739
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/masari/default.nix b/pkgs/applications/blockchains/masari/default.nix
> @@ -1,25 +1,35 @@
> [...]
> -, lmdb, miniupnpc, readline }:
> +, lmdb, miniupnpc, readline, git, zeromq, libsodium, rapidjson, cppzmq }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "masari";
> -  version = "0.1.4.0";
> +  name = "masari";
> +  version = "latest-2022-10-09";

We use the `unstable-` prefix
```suggestion
  version = "unstable-2022-10-09";
```
