From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.betterproto: init at 2.0.0b5
Date: Sun, 21 Aug 2022 02:05:36 +0000
Message-ID: <187533.rc950774324@nixpkgs.nixlore.dev>
In-Reply-To: <187533.patch.406d2283ccc7@nixpkgs.nixlore.dev>
References: <187533@nixpkgs.nixlore.dev> <187533.patch.406d2283ccc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187533#discussion_r950774324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/betterproto/default.nix b/pkgs/development/python-modules/betterproto/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  doCheck = false;
> +  passthru.tests.generation = callPackage ./test.nix { };
> +
> +  meta = with lib; {
> +    description = "Clean, modern, Python 3.6+ code generator & library for Protobuf 3 and async gRPC";
> +    longDescription = ''
> +      This project aims to provide an improved experience when using Protobuf / gRPC in a modern Python
> +      environment by making use of modern language features and generating readable, understandable,

```suggestion
      environment by making use of modern language features and generating readable, understandable,
```
