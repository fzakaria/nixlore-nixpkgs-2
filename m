From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Clean up how linux and gcc config is specified
Date: Thu, 31 Dec 2020 19:18:02 +0000
Message-ID: <107214.rc550664353@nixpkgs.nixlore.dev>
In-Reply-To: <107214.rc546346546@nixpkgs.nixlore.dev>
References: <107214@nixpkgs.nixlore.dev> <107214.rc546346546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107214#discussion_r550664353
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -1,58 +1,185 @@
>  { lib }:
>  rec {
> +  blank = { linux-config = {}; gcc = {}; rustc = {}; };

```suggestion
  blank = { linux-kernel = {}; gcc = {}; rustc = {}; };
```
