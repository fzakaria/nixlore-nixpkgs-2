From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mamba: 1.8 -> 2.2
Date: Sat, 08 May 2021 19:03:33 +0000
Message-ID: <122193.rc628784829@nixpkgs.nixlore.dev>
In-Reply-To: <122193.patch.28657effeb52@nixpkgs.nixlore.dev>
References: <122193@nixpkgs.nixlore.dev> <122193.patch.28657effeb52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122193#discussion_r628784829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mamba/default.nix b/pkgs/applications/audio/mamba/default.nix
> @@ -13,17 +14,17 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "049gvdvvv3hkh1b47h0bia02g1p71agwh6g7q0n4yxz4d81b8kha";
> +    sha256 = "1885qxyfkpslzk0aaaaws0x73b10h9nbr04jkk7xhkya25gf280m";
>      fetchSubmodules = true;
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config vim ];

```suggestion
  nativeBuildInputs = [ pkg-config unixtools.xxd ];
```
