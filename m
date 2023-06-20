From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multipass: 1.12.0 -> 1.12.1
Date: Tue, 20 Jun 2023 19:04:29 +0000
Message-ID: <238719.rc1235710495@nixpkgs.nixlore.dev>
In-Reply-To: <238719.patch.08110fcd191c@nixpkgs.nixlore.dev>
References: <238719@nixpkgs.nixlore.dev> <238719.patch.08110fcd191c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238719#discussion_r1235710495
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/multipass/default.nix b/pkgs/tools/virtualization/multipass/default.nix
> @@ -46,7 +46,7 @@ stdenv.mkDerivation
>      owner = "canonical";
>      repo = "multipass";
>      rev = "refs/tags/v${version}";
> -    sha256 = "sha256-CwyiLkpyTfn4734ESnHHWwiMdy3AP0BuQv6Uc1nTAuU=";
> +    sha256 = "sha256-8wRho/ECWxiE6rNqjBzaqFaIdhXzOzFuCcQ4zzfSmb4=";

```suggestion
    hash = "sha256-8wRho/ECWxiE6rNqjBzaqFaIdhXzOzFuCcQ4zzfSmb4=";
```
