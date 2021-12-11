From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boehmgc: 8.0.6 -> 8.2.0
Date: Sat, 11 Dec 2021 15:01:56 +0000
Message-ID: <150236.rc767162576@nixpkgs.nixlore.dev>
In-Reply-To: <150236.patch.80b05635f147@nixpkgs.nixlore.dev>
References: <150236@nixpkgs.nixlore.dev> <150236.patch.80b05635f147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150236#discussion_r767162576
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
> @@ -1,18 +1,18 @@
>  { lib, stdenv, fetchurl
>  , autoreconfHook
> -, enableLargeConfig ? false # doc: https://github.com/ivmai/bdwgc/blob/v8.0.6/doc/README.macros#L195
> +, enableLargeConfig ? false # doc: https://github.com/ivmai/bdwgc/blob/v8.2.0/doc/README.macros#L195

```suggestion
, enableLargeConfig ? false # doc: https://github.com/ivmai/bdwgc/blob/v8.2.0/doc/README.macros#L199
```
