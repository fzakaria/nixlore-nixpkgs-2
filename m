From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grex: 1.4.2 -> 1.4.4
Date: Thu, 24 Aug 2023 18:05:38 +0000
Message-ID: <251182.rc1304692258@nixpkgs.nixlore.dev>
In-Reply-To: <251182.patch.2ab60c5d2948@nixpkgs.nixlore.dev>
References: <251182@nixpkgs.nixlore.dev> <251182.patch.2ab60c5d2948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251182#discussion_r1304692258
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grex/default.nix b/pkgs/tools/misc/grex/default.nix
> @@ -6,16 +6,16 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-kbrBnpoVeXSgmIqElpfAnoSutYwsnFaxFJpRsJPUE8k=";
> +    sha256 = "sha256-ef1eUxeCznIgXLoywwJmnLkTGdW1AmGwCin9DLU9kAs=";
>    };
>  
> -  cargoSha256 = "sha256-WO8h5JUEiCpfsROQoRZj7I6em6REcJ2PfmoGN1zKRPg=";
> +  cargoSha256 = "sha256-XLH+fS3fwRcWmVOzTjUacV010N37Oofs9Tbixdka1qY=";

```suggestion
  cargoHash = "sha256-XLH+fS3fwRcWmVOzTjUacV010N37Oofs9Tbixdka1qY=";
```
