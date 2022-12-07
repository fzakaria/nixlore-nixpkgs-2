From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Wed, 07 Dec 2022 21:31:19 +0000
Message-ID: <200756.rc1042702320@nixpkgs.nixlore.dev>
In-Reply-To: <200756.rc1038655276@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.rc1038655276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1042702320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/janusgraph/unwrapped.nix b/pkgs/servers/nosql/janusgraph/unwrapped.nix
> @@ -0,0 +1,93 @@
> [...]
> +, jdk
> +, protobuf
> +, protoc-gen-grpc-java
> +, unzip
> +, version
> +, src
> +, srcIsBinary ? false
> +, outputHash ? null

```suggestion
, outputHash
```

if it must be set then we should not set a default value
