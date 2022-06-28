From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deadbeef 1.8.4 -> 1.9.1
Date: Tue, 28 Jun 2022 14:10:54 +0000
Message-ID: <173484.rc908533281@nixpkgs.nixlore.dev>
In-Reply-To: <173484.patch.ad892591a583@nixpkgs.nixlore.dev>
References: <173484@nixpkgs.nixlore.dev> <173484.patch.ad892591a583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173484#discussion_r908533281
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/swift-corelibs-libdispatch/default.nix b/pkgs/development/libraries/swift-corelibs-libdispatch/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, cmake, ninja
> +, overrideCC
> +, clang ? pkgs.clang_10
> +, libbsd
> +, libsystemtap}:
> +
> +let
> +  version = "swift-5.5-RELEASE";

Maybe

```suggestion
  version = "5.5";
```
