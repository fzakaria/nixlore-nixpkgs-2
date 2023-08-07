From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonk: init at 0.3.2
Date: Mon, 07 Aug 2023 12:23:30 +0000
Message-ID: <194560.rc1285791696@nixpkgs.nixlore.dev>
In-Reply-To: <194560.patch.75c8b4cf2889@nixpkgs.nixlore.dev>
References: <194560@nixpkgs.nixlore.dev> <194560.patch.75c8b4cf2889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194560#discussion_r1285791696
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bonk/default.nix b/pkgs/tools/misc/bonk/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "bonk";
> +  version = "0.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "elliot40404";
> +    repo = "bonk";
> +    rev = "v${version}";
> +    sha256 = "sha256-Y6Hia+B7kIvdvpuZwWGJBsn+pOBmMynXai4KWkNs4ck=";

```suggestion
    hash = "sha256-Y6Hia+B7kIvdvpuZwWGJBsn+pOBmMynXai4KWkNs4ck=";
```
