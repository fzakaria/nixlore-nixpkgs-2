From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Sun, 18 Jun 2023 01:48:06 +0000
Message-ID: <167249.rc1233173073@nixpkgs.nixlore.dev>
In-Reply-To: <167249.patch.6faf0f3b6598@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.patch.6faf0f3b6598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r1233173073
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/whoogle-search.nix b/nixos/tests/whoogle-search.nix
> @@ -0,0 +1,22 @@
> +import ./make-test-python.nix ({ pkgs, lib, ...} : {
> +  name = "whoogle-search";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ seberm ];
> +  };

```suggestion
  meta.maintainers = with lib.maintainers; [ seberm ];
```
