From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gallia: 1.0.3 -> 1.1.4
Date: Wed, 25 Jan 2023 16:58:17 +0000
Message-ID: <206209.rc1086908179@nixpkgs.nixlore.dev>
In-Reply-To: <206209.patch.6c9748bb9670@nixpkgs.nixlore.dev>
References: <206209@nixpkgs.nixlore.dev> <206209.patch.6c9748bb9670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206209#discussion_r1086908179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gallia/default.nix b/pkgs/tools/security/gallia/default.nix
> @@ -2,20 +2,23 @@
> [...]
>      repo = pname;
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-CoZ3niGuEjcaSyIGc0MIy95v64nTbhgqW/0uz4a/f1o=";
> +    hash = "sha256-McHzHK404kDB992T2f84dZHDxujpPIz4qglYMmv3kTw=";
>    };
>  
> +  disabled = python3.pkgs.pythonOlder "3.10";
> +

```suggestion
```

that will never be the case in nixpkgs
