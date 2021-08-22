From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ZTS: init zfs test suite nixos tests (WIP)
Date: Sun, 22 Aug 2021 05:54:48 +0000
Message-ID: <110873.rc693446892@nixpkgs.nixlore.dev>
In-Reply-To: <110873.patch.f82ce38d56a5@nixpkgs.nixlore.dev>
References: <110873@nixpkgs.nixlore.dev> <110873.patch.f82ce38d56a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110873#discussion_r693446892
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs-tests.nix b/nixos/tests/zfs-tests.nix
> @@ -0,0 +1,221 @@
> [...]
> +    '';
> +  });
> +in {
> +  name = "zfs-tests";
> +  passthru = {
> +    inherit zfsForTesting;
> +  };
> +  meta = with pkgs.stdenv.lib.maintainers; {

```suggestion
  meta = with lib.maintainers; {
```
