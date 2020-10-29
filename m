From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri-bundler: init at 0.9.3
Date: Thu, 29 Oct 2020 17:56:18 +0000
Message-ID: <102064.rc514457489@nixpkgs.nixlore.dev>
In-Reply-To: <102064.patch.4c0f00713535@nixpkgs.nixlore.dev>
References: <102064@nixpkgs.nixlore.dev> <102064.patch.4c0f00713535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102064#discussion_r514457489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-tauri-bundler/default.nix b/pkgs/tools/package-management/cargo-tauri-bundler/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "cargo-tauri-bundler";
> +  inherit version;
> +
> +  src = tauriSourcePatched;
> +
> +  cargoSha256 = "f55QXLm4qix52Y624pBypIPgvv0ApdT2XrWFkAK9TKM=";
> +
> +  buildInputs = [ ] ++ stdenv.lib.optionals stdenv.isDarwin [

```suggestion
  buildInputs = [ ] ++ lib.optionals stdenv.isDarwin [
```
