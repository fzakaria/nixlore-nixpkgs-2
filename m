From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taro: init at 0.1.0-alpha
Date: Wed, 28 Sep 2022 22:09:39 +0000
Message-ID: <193397.rc982901869@nixpkgs.nixlore.dev>
In-Reply-To: <193397.patch.90791dc4e1c0@nixpkgs.nixlore.dev>
References: <193397@nixpkgs.nixlore.dev> <193397.patch.90791dc4e1c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193397#discussion_r982901869
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/taro/default.nix b/pkgs/applications/blockchains/taro/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-0kEdGHi+R9Ns3cVgHSpK/GMVqi8xU/xV831ogV2ErYM=";
> +  };
> +
> +  vendorSha256 = "sha256-huQZy62lx82lmuCQ7RQ+7SLMJIBYKfXbw+2ZkswPXxw=";
> +
> +  subPackages = [ "cmd/tarocli" "cmd/tarod" ];
> +

[As explained here](https://github.com/NixOS/nixpkgs/issues/177698).
```suggestion

ldflags = [ "-s" "-w" ];

```
