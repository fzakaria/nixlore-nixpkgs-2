From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lilex: init at 2.200
Date: Mon, 14 Aug 2023 11:12:24 +0000
Message-ID: <241666.rc1293330888@nixpkgs.nixlore.dev>
In-Reply-To: <241666.patch.cc81b16847d2@nixpkgs.nixlore.dev>
References: <241666@nixpkgs.nixlore.dev> <241666.patch.cc81b16847d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241666#discussion_r1293330888
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/lilex/default.nix b/pkgs/data/fonts/lilex/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "2.200";
> +
> +  src = fetchzip {
> +    url = "https://github.com/mishamyrt/Lilex/releases/download/${finalAttrs.version}/Lilex.zip";
> +    hash = "sha256-MPQfqCMFMjcAlMos1o4bC+I+cvQYwr2TjI4Q03QeuaQ=";
> +    stripRoot = false;
> +  };
> +

```suggestion
```
