From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Fri, 20 Oct 2023 14:01:04 +0000
Message-ID: <254813.rc1367017762@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1367017762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rosenpass/default.nix b/pkgs/tools/networking/rosenpass/default.nix
> @@ -1,85 +1,51 @@
> [...]
>  
>    nativeBuildInputs = [
>      cmake # for oqs build in the oqs-sys crate
> -    makeWrapper # for the rp shellscript
>      pkg-config # let libsodium-sys-stable find libsodium
> -    removeReferencesTo
>      rustPlatform.bindgenHook # for C-bindings in the crypto libs
> +    installShellFiles # for installManPage

```suggestion
    installShellFiles
```
