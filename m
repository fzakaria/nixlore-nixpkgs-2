From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subxt: init at 0.31.0
Date: Mon, 09 Oct 2023 19:43:39 +0000
Message-ID: <231226.rc1350733034@nixpkgs.nixlore.dev>
In-Reply-To: <231226.r1665156291@nixpkgs.nixlore.dev>
References: <231226@nixpkgs.nixlore.dev> <231226.r1665156291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231226#discussion_r1350733034
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/subkey/default.nix b/pkgs/development/tools/subkey/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeBuildInputs = [ clang ];
> +
> +  PROTOC = "${protobuf}/bin/protoc";
> +  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/paritytech/substrate";
> +    description = "Key generation and management for substrate chains.";

```suggestion
    description = "Key generation and management for substrate chains";
```
