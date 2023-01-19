From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add graphite-cli package
Date: Thu, 19 Jan 2023 18:35:26 +0000
Message-ID: <211604.rc1081670626@nixpkgs.nixlore.dev>
In-Reply-To: <211604.r1262387381@nixpkgs.nixlore.dev>
References: <211604@nixpkgs.nixlore.dev> <211604.r1262387381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211604#discussion_r1081670626
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/graphite-cli/default.nix b/pkgs/development/tools/graphite-cli/default.nix
> @@ -0,0 +1,12 @@
> +{ pkgs }:

```suggestion
{ pkgs, lib }:
```
