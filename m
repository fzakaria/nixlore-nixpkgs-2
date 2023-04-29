From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmserve: init at 1.0.0
Date: Sat, 29 Apr 2023 10:04:10 +0000
Message-ID: <228659.rc1181035053@nixpkgs.nixlore.dev>
In-Reply-To: <228659.r1406926664@nixpkgs.nixlore.dev>
References: <228659@nixpkgs.nixlore.dev> <228659.r1406926664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228659#discussion_r1181035053
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/wasmserve/default.nix b/pkgs/servers/wasmserve/default.nix
> @@ -0,0 +1,22 @@
> +{ buildGoModule
> +, lib
> +, fetchFromGitHub
> +}:
> +buildGoModule {
> +  pname = "wasmserve";
> +  version = "2022-11-29";

```suggestion
  version = "unstable-2022-11-29";
```
