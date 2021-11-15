From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zephyr-sdk: init at 0.13.1
Date: Mon, 15 Nov 2021 10:53:45 +0000
Message-ID: <141694.rc749210419@nixpkgs.nixlore.dev>
In-Reply-To: <141694.patch.50ec7a37cdad@nixpkgs.nixlore.dev>
References: <141694@nixpkgs.nixlore.dev> <141694.patch.50ec7a37cdad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141694#discussion_r749210419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/zephyr-sdk/default.nix b/pkgs/development/embedded/zephyr-sdk/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "zephyr-sdk";
> +  version = "0.13.1";
> +
> +  nativeBuildInputs = [
> +    python38
> +    autoPatchelfHook # We can use normal autopatchelf since all the binaries in sysroots are static

```suggestion
    autoPatchelfHook
```

autoPatchelfHook is just the lazy variant of autopatchelf. You can always use it instead.
